"""Synthesises the app's interface sounds into assets/sounds/*.ogg.

Every sound is generated here from sine waves, noise and simple physical
models: no recording, no sample library, so the files are original and free
of rights. They share one musical key (A major) and one "glass and air"
palette, so they sound like a family:

    tap          soft click on a button or toggle
    select       a short rising "pop" when an answer is chosen
    correct      two rising glass notes: a right answer
    module_done  an arpeggio and a warm pad: a module or session finished
    goal_done    a plucked chord: the daily goal reached
    badge        a glass riser that lands on a bright chord: a badge earned
    level_up     a whoosh that blooms into a chord: a mastery tier reached
    whoosh       an airy sweep for a reveal (results, feedback)
    notify       two soft mallet notes: an analysis is ready
    logo         the splash: a whoosh while the logo is traced, then a
                 bloom of bells when the gold dot lands (at 0.85 s). With
                 --logo-hit FILE, the landing is the loudest sound of FILE
                 (a recording or a video) instead of the bells.

Design rules, from UI sound guidelines: short (taps under 100 ms, feedback
under 0.6 s, celebrations under 1.6 s), energy in the 0.5-8 kHz band that
phone speakers reproduce, matched loudness (taps quieter than rewards), no
sound for a wrong answer.

Run (needs numpy, scipy, soundfile and an ffmpeg with libopus):

    python3 -m venv /tmp/sfx && /tmp/sfx/bin/pip install numpy scipy soundfile imageio-ffmpeg
    /tmp/sfx/bin/python tool/audio/generate_sfx.py

Only some sounds: name them (`... generate_sfx.py logo`). The shipped logo
sound was made with `--logo-hit PATH` (a recording kept out of the
repository); without it, the logo ends with the synthesised bells.

The random generator is seeded, so the same code gives the same files.
"""

from __future__ import annotations

import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

import numpy as np
import soundfile as sf
from scipy import signal

SR = 48_000
ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "assets" / "sounds"
rng = np.random.default_rng(2026)

# A major, equal temperament.
A3, A4, CS5, E5, A5 = 220.0, 440.0, 554.37, 659.26, 880.0
CS6, E6, FS6, A6, B6 = 1108.73, 1318.51, 1479.98, 1760.0, 1975.53
CS7, E7, A7 = 2217.46, 2637.02, 3520.0


# ---- Building blocks ---------------------------------------------------------


def t_axis(seconds: float) -> np.ndarray:
    return np.arange(int(seconds * SR)) / SR


def place(out: np.ndarray, sound: np.ndarray, at: float, gain: float = 1.0):
    """Mixes [sound] into [out] starting at [at] seconds. The end of the
    sound is faded, so that cutting it short never clicks."""
    i = int(at * SR)
    end = min(len(out), i + len(sound))
    part = sound[: end - i].copy()
    fade = min(len(part), int(0.06 * SR))
    if fade:
        part[-fade:] *= np.cos(np.linspace(0, np.pi / 2, fade)) ** 2
    out[i:end] += gain * part


def taper(x: np.ndarray, seconds: float = 0.03) -> np.ndarray:
    """Fades the last [seconds] out, so the sound never stops on a click."""
    x = x.copy()
    n = min(len(x), int(seconds * SR))
    if n:
        x[-n:] *= np.cos(np.linspace(0, np.pi / 2, n)) ** 2
    return x


def decay(t: np.ndarray, tau: float, attack: float = 0.002) -> np.ndarray:
    """A fast linear attack, then an exponential decay."""
    env = np.exp(-t / tau)
    if attack > 0:
        env *= np.clip(t / attack, 0, 1)
    return env


def glide(f0: float, f1: float, seconds: float, total: float) -> np.ndarray:
    """A frequency curve: an exponential glide from f0 to f1, then held."""
    t = t_axis(total)
    k = np.clip(t / seconds, 0, 1)
    return f0 * (f1 / f0) ** k


def osc(freq: np.ndarray | float, seconds: float) -> np.ndarray:
    t = t_axis(seconds)
    f = np.broadcast_to(np.asarray(freq, dtype=float), t.shape)
    return np.sin(2 * np.pi * np.cumsum(f) / SR)


def glass(freq: float, seconds: float = 0.9, tau: float = 0.28,
          bright: float = 1.0) -> np.ndarray:
    """A struck glass or celesta note: a few partials, the higher ones
    dying faster, and a tiny noise "tick" at the strike."""
    t = t_axis(seconds)
    partials = [(1.0, 1.0, 1.0), (2.0, 0.32, 0.55), (3.0, 0.12, 0.35),
                (4.17, 0.07 * bright, 0.22), (5.43, 0.035 * bright, 0.15)]
    x = np.zeros_like(t)
    for ratio, amp, life in partials:
        f = freq * ratio
        if f > SR / 2.2:
            continue
        x += amp * np.sin(2 * np.pi * f * t + rng.uniform(0, 1)) * decay(
            t, tau * life, 0.0015)
    tick = bandpass(rng.standard_normal(len(t)), 3000, 9000) * decay(t, 0.003, 0)
    return x + 0.08 * tick


def mallet(freq: float, seconds: float = 0.8, tau: float = 0.22) -> np.ndarray:
    """A soft marimba-like note: the fundamental and the 4th and 10th
    partials, which die quickly."""
    t = t_axis(seconds)
    x = np.sin(2 * np.pi * freq * t) * decay(t, tau, 0.002)
    x += 0.12 * np.sin(2 * np.pi * freq * 3.98 * t) * decay(t, tau * 0.25, 0.001)
    x += 0.03 * np.sin(2 * np.pi * freq * 9.9 * t) * decay(t, tau * 0.08, 0.0005)
    return x


def pluck(freq: float, seconds: float = 1.0, brightness: float = 0.55) -> np.ndarray:
    """Karplus-Strong plucked string: warm, with a natural decay."""
    n = int(seconds * SR)
    period = SR / freq
    size = int(period)
    frac = period - size
    buf = signal.lfilter([1 - brightness], [1, -brightness],
                         rng.uniform(-1, 1, size))
    buf -= buf.mean()  # no DC: the loop would keep it forever
    out = np.zeros(n)
    prev = 0.0
    for i in range(n):
        j = i % size
        cur = buf[j]
        out[i] = cur
        # Two-point average, with a little fractional delay for the tuning.
        nxt = buf[(j + 1) % size]
        buf[j] = 0.996 * ((1 - frac) * cur + frac * nxt + cur + prev) / 3
        prev = cur
    return out * decay(np.arange(n) / SR, 0.7, 0.001)


def pad(freqs: list[float], seconds: float, attack: float, release: float) -> np.ndarray:
    """A soft sustained chord of slightly detuned sines."""
    t = t_axis(seconds)
    x = np.zeros_like(t)
    for f in freqs:
        for detune in (-0.0025, 0.0025):
            x += np.sin(2 * np.pi * f * (1 + detune) * t + rng.uniform(0, 6.28))
    env = np.clip(t / attack, 0, 1) * np.clip((seconds - t) / release, 0, 1)
    return x * env / (2 * len(freqs))


def bandpass(x: np.ndarray, lo: float, hi: float, order: int = 2) -> np.ndarray:
    sos = signal.butter(order, [lo, min(hi, SR / 2.1)], "bandpass", fs=SR, output="sos")
    return signal.sosfilt(sos, x)


def sweep_noise(seconds: float, f_from: float, f_to: float, q: float = 1.6,
                f_end: float | None = None) -> np.ndarray:
    """White noise through a band-pass filter whose centre moves from f_from
    to f_to (then to f_end, if given): the body of a whoosh."""
    n = int(seconds * SR)
    noise = rng.standard_normal(n)
    t = np.arange(n) / n
    if f_end is None:
        centre = f_from * (f_to / f_from) ** t
    else:
        half = t < 0.55
        centre = np.where(
            half,
            f_from * (f_to / f_from) ** np.clip(t / 0.55, 0, 1),
            f_to * (f_end / f_to) ** np.clip((t - 0.55) / 0.45, 0, 1),
        )
    # State-variable filter, sample by sample (the centre changes each time).
    out = np.zeros(n)
    low = band = 0.0
    damp = 1 / q
    for i in range(n):
        f = 2 * np.sin(np.pi * min(centre[i], SR / 6) / SR)
        high = noise[i] - low - damp * band
        band += f * high
        low += f * band
        out[i] = band
    return out


def reverb(x: np.ndarray, tail: float = 0.6, wet: float = 0.2,
           tone: float = 6500) -> np.ndarray:
    """A small, soft room: convolution with decaying, filtered noise."""
    t = t_axis(tail)
    ir = rng.standard_normal(len(t)) * np.exp(-t / (tail / 6.5))
    ir = signal.sosfilt(signal.butter(2, tone, "lowpass", fs=SR, output="sos"), ir)
    ir[: int(0.012 * SR)] = 0  # pre-delay
    ir /= np.sqrt(np.sum(ir ** 2))
    padded = np.concatenate([x, np.zeros(len(t))])
    return padded + wet * signal.fftconvolve(padded, ir)[: len(padded)]


def finish(x: np.ndarray, loudness_db: float) -> np.ndarray:
    """Trims, fades, and sets the perceived loudness (an RMS over the
    loudest 100 ms after a speaker-like filter), with peaks under -1 dBFS."""
    x = signal.sosfilt(signal.butter(2, 30, "highpass", fs=SR, output="sos"), x)
    keep = np.nonzero(np.abs(x) > 10 ** (-70 / 20) * np.max(np.abs(x)))[0]
    x = x[: keep[-1] + 1] if len(keep) else x
    fade_in, fade_out = int(0.0008 * SR), int(min(0.04, len(x) / SR / 4) * SR)
    x[:fade_in] *= np.linspace(0, 1, fade_in)
    x[-fade_out:] *= np.linspace(1, 0, fade_out) ** 2
    # What a phone speaker lets through: little under 300 Hz.
    heard = signal.sosfilt(signal.butter(2, 300, "highpass", fs=SR, output="sos"), x)
    win = int(0.1 * SR)
    if len(heard) > win:
        power = np.convolve(heard ** 2, np.ones(win) / win, "valid")
        rms = np.sqrt(power.max())
    else:
        rms = np.sqrt(np.mean(heard ** 2))
    x *= 10 ** (loudness_db / 20) / (rms + 1e-12)
    peak = np.max(np.abs(x))
    ceiling = 10 ** (-1 / 20)
    if peak > ceiling:
        x *= ceiling / peak
    return x


# ---- The sounds --------------------------------------------------------------


def tap() -> np.ndarray:
    total = 0.07
    t = t_axis(total)
    body = osc(glide(1650, 1250, 0.02, total), total) * decay(t, 0.011, 0.0008)
    air = bandpass(rng.standard_normal(len(t)), 2500, 7000) * decay(t, 0.0025, 0)
    return finish(taper(0.8 * body + 0.35 * air, 0.01), -27)


def select() -> np.ndarray:
    total = 0.14
    t = t_axis(total)
    f = glide(430, 880, 0.04, total)
    x = osc(f, total) + 0.14 * osc(2 * f, total)
    x *= decay(t, 0.042, 0.003)
    return finish(reverb(taper(x, 0.04), 0.25, 0.08), -24)


def correct() -> np.ndarray:
    out = np.zeros(int(0.6 * SR))
    place(out, glass(E6, 0.5, 0.18), 0.0, 0.85)
    place(out, glass(A6, 0.55, 0.24), 0.075, 1.0)
    return finish(reverb(out, 0.5, 0.16), -21)


def module_done() -> np.ndarray:
    out = np.zeros(int(1.2 * SR))
    for i, f in enumerate([A5, CS6, E6, A6]):
        place(out, glass(f, 0.8, 0.22 + 0.05 * i), 0.075 * i, 0.7 + 0.1 * i)
    place(out, glass(E7, 0.6, 0.18, bright=0.5), 0.3, 0.18)
    place(out, pad([A4, CS5, E5], 1.0, 0.09, 0.6), 0.2, 0.55)
    return finish(reverb(out, 0.7, 0.2), -19)


def goal_done() -> np.ndarray:
    out = np.zeros(int(1.1 * SR))
    for i, f in enumerate([A4, E5, A5, CS6]):
        place(out, pluck(f, 1.0, 0.5), 0.028 * i, 0.9 - 0.1 * i)
    place(out, glass(A6, 0.6, 0.2, bright=0.6), 0.12, 0.22)
    return finish(reverb(out, 0.6, 0.18), -19)


def badge() -> np.ndarray:
    out = np.zeros(int(1.6 * SR))
    rise = 0.45
    t = t_axis(rise)
    swell = (t / rise) ** 2.2
    glass_rise = sum(a * np.sin(2 * np.pi * A5 * r * t) for r, a in
                     [(1, 0.5), (2, 0.35), (3, 0.22), (4, 0.15), (6, 0.08)])
    place(out, glass_rise * swell, 0.0, 0.35)
    place(out, sweep_noise(rise, 1800, 7000, q=3) * swell, 0.0, 0.3)
    for f, g in [(E6, 0.6), (A6, 0.9), (CS7, 0.45)]:
        place(out, glass(f, 1.1, 0.35), rise, g)
    place(out, glass(A7, 0.7, 0.2, bright=0.4), rise + 0.06, 0.12)
    return finish(reverb(out, 0.9, 0.24), -18)


def level_up() -> np.ndarray:
    out = np.zeros(int(2.0 * SR))
    rise = 0.5
    t = t_axis(rise)
    place(out, sweep_noise(rise, 400, 5000, q=1.4) * (t / rise) ** 1.6, 0.0, 0.38)
    place(out, osc(glide(A4, A5, rise, rise), rise) * (t / rise) ** 2, 0.0, 0.12)
    bloom = rise - 0.02
    for f, g in [(A5, 0.55), (CS6, 0.5), (E6, 0.55), (A6, 0.7), (B6, 0.25)]:
        place(out, glass(f, 1.4, 0.45), bloom, g)
    place(out, pad([A3, E5, A5], 1.3, 0.04, 0.9), bloom, 0.35)
    # A falling shimmer after the bloom.
    for i, f in enumerate([A7, E7, CS7, A6]):
        place(out, glass(f, 0.5, 0.12, bright=0.3), bloom + 0.09 + 0.045 * i, 0.12)
    return finish(reverb(out, 1.1, 0.26), -18)


def whoosh() -> np.ndarray:
    total = 0.5
    t = t_axis(total)
    env = np.clip(t / 0.19, 0, 1) ** 1.5 * np.clip((total - t) / 0.31, 0, 1) ** 1.8
    air = sweep_noise(total, 800, 3800, q=1.3, f_end=1800) * env
    shimmer = (0.5 * np.sin(2 * np.pi * 3300 * t) + 0.3 * np.sin(2 * np.pi * 7700 * t))
    shimmer *= env * (0.6 + 0.4 * np.sin(2 * np.pi * 11 * t))
    return finish(reverb(air + 0.05 * shimmer, 0.4, 0.15), -24)


def notify() -> np.ndarray:
    out = np.zeros(int(0.8 * SR))
    place(out, mallet(CS6, 0.6, 0.2), 0.0, 0.8)
    place(out, mallet(A6, 0.7, 0.26), 0.11, 1.0)
    return finish(reverb(out, 0.5, 0.16), -21)


def load_hit(path: Path) -> tuple[np.ndarray, float]:
    """The landing sound from a recording (any file ffmpeg reads, video
    included): the loudest event, from its onset to the end of its tail.
    Returns the sound and its fundamental frequency."""
    with tempfile.TemporaryDirectory() as tmp:
        wav = Path(tmp) / "hit.wav"
        subprocess.run(
            [ffmpeg(), "-hide_banner", "-loglevel", "error", "-y", "-i", str(path),
             "-vn", "-ac", "1", "-ar", str(SR), str(wav)],
            check=True,
        )
        x, _ = sf.read(wav)
    x = signal.sosfilt(signal.butter(2, 40, "highpass", fs=SR, output="sos"), x)
    win = int(0.005 * SR)
    env = np.convolve(np.abs(x), np.ones(win) / win, "same")
    peak = int(np.argmax(env))
    # Onset: walk back from the peak to where the level is near the floor.
    onset = peak
    while onset > 0 and env[onset] > 0.02 * env[peak]:
        onset -= 1
    onset = max(0, onset - int(0.004 * SR))
    # End: the tail is over once a 50 ms window stays 50 dB under the peak.
    step = int(0.05 * SR)
    end = peak
    while end + step < len(x) and np.sqrt(np.mean(x[end:end + step] ** 2)) > (
        10 ** (-50 / 20) * env[peak]
    ):
        end += step
    hit = x[onset:end + step].copy()
    fade_in, fade_out = int(0.002 * SR), int(0.12 * SR)
    hit[:fade_in] *= np.linspace(0, 1, fade_in)
    hit[-fade_out:] *= np.cos(np.linspace(0, np.pi / 2, fade_out)) ** 2
    # Fundamental: the strongest partial in the first 150 ms.
    body = hit[: int(0.15 * SR)] * np.hanning(min(len(hit), int(0.15 * SR)))
    spectrum = np.abs(np.fft.rfft(body, 1 << 16))
    freqs = np.fft.rfftfreq(1 << 16, 1 / SR)
    band = (freqs > 80) & (freqs < 2000)
    f0 = float(freqs[band][np.argmax(spectrum[band])])
    return hit, f0


# A recording for the end of the logo sound (--logo-hit), in place of the
# synthesised bells.
LOGO_HIT: Path | None = None


def logo() -> np.ndarray:
    """Matches the splash: the M is traced over 0-0.85 s, then the gold dot
    lands with a burst of light (or with the --logo-hit recording)."""
    trace = 0.85
    t = t_axis(trace)
    swell = (t / trace) ** 1.7
    if LOGO_HIT is not None:
        hit_sound, f0 = load_hit(LOGO_HIT)
        out = np.zeros(int((trace + len(hit_sound) / SR + 0.6) * SR))
        # The trace glides up an octave to the recording's own pitch, so the
        # two parts sound like one gesture.
        place(out, sweep_noise(trace, 600, 4500, q=1.5) * swell, 0.0, 0.34)
        place(out, osc(glide(f0, 2 * f0, trace, trace), trace) * swell ** 1.4,
              0.0, 0.09)
        out = reverb(out, 0.6, 0.2)[: len(out)]
        # The recording swells for a moment before its loudest point: start
        # it early enough that this point lands 50 ms after the dot does.
        win = int(0.005 * SR)
        env = np.convolve(np.abs(hit_sound), np.ones(win) / win, "same")
        loudest = int(np.argmax(env)) / SR
        at = max(trace - 0.15, trace + 0.05 - loudest)
        place(out, hit_sound / np.max(np.abs(hit_sound)), at, 1.0)
        return finish(out, -19)
    out = np.zeros(int(2.4 * SR))
    place(out, sweep_noise(trace, 600, 4500, q=1.5) * swell, 0.0, 0.34)
    place(out, osc(glide(A4, A5, trace, trace), trace) * swell ** 1.4, 0.0, 0.09)
    hit = trace
    # Soft weight under the bloom, for phones that can play it.
    tw = t_axis(0.35)
    place(out, np.sin(2 * np.pi * A3 * tw) * decay(tw, 0.09, 0.003), hit, 0.35)
    for f, g in [(A5, 0.5), (E6, 0.55), (A6, 0.75), (CS7, 0.4)]:
        place(out, glass(f, 1.5, 0.5), hit, g)
    for i, f in enumerate([A7, E7, CS7, A6, E6]):
        place(out, glass(f, 0.5, 0.11, bright=0.3), hit + 0.07 + 0.04 * i, 0.11)
    return finish(reverb(out, 1.2, 0.28), -19)


SOUNDS = {
    "tap": tap,
    "select": select,
    "correct": correct,
    "module_done": module_done,
    "goal_done": goal_done,
    "badge": badge,
    "level_up": level_up,
    "whoosh": whoosh,
    "notify": notify,
    "logo": logo,
}


def ffmpeg() -> str:
    found = shutil.which("ffmpeg")
    if found:
        return found
    try:
        import imageio_ffmpeg
    except ImportError:
        sys.exit("ffmpeg not found: install it, or pip install imageio-ffmpeg")
    return imageio_ffmpeg.get_ffmpeg_exe()


def main() -> None:
    global LOGO_HIT
    OUT.mkdir(parents=True, exist_ok=True)
    exe = ffmpeg()
    args = sys.argv[1:]
    if "--logo-hit" in args:
        i = args.index("--logo-hit")
        LOGO_HIT = Path(args[i + 1])
        del args[i:i + 2]
    only = set(args)
    with tempfile.TemporaryDirectory() as tmp:
        for name, make in SOUNDS.items():
            if only and name not in only:
                continue
            wav = Path(tmp) / f"{name}.wav"
            sf.write(wav, make().astype(np.float32), SR, subtype="FLOAT")
            target = OUT / f"{name}.ogg"
            subprocess.run(
                [exe, "-hide_banner", "-loglevel", "error", "-y", "-i", str(wav),
                 "-c:a", "libopus", "-b:a", "64k", "-ac", "1",
                 "-map_metadata", "-1", str(target)],
                check=True,
            )
            print(f"{target.relative_to(ROOT)}: {target.stat().st_size / 1024:.1f} KB")


if __name__ == "__main__":
    main()
