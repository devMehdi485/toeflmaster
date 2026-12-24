#!/usr/bin/env python3
"""Adds a description (context for translators and reviewers) to every
string of lib/l10n/app_en.arb that has none. Run after adding strings;
existing descriptions are kept.

    python3 tool/l10n/descriptions.py
"""
import json, re
from pathlib import Path

ARB = Path(__file__).resolve().parents[2] / "lib/l10n/app_en.arb"

BUTTON = "Button label: keep it short (about 20 characters)."
TAB = "Bottom navigation tab: one short word if possible (about 10 characters)."

PREFIX = [
    ("nav", TAB),
    ("action", BUTTON),
    ("skill", "Name of one of the four TOEFL skills. Keep the English name if that is what learners of your language use for the test sections; otherwise translate."),
    ("taskDesc", "One-line description of a TOEFL task type, under its official English name (the name itself is not translated)."),
    ("blockerTip", "Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone."),
    ("blocker", "Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words."),
    ("focus", "Kind of session in the 7-day study plan: 2 or 3 words."),
    ("planFree", "Plans screen, free plan card."),
    ("planPass", "Plans screen, paid 'Exam Pass' card. Prices are placeholders until payments open."),
    ("sync", "Settings, account card: state of the synchronisation with the server."),
    ("model", "Offline analysis pack (downloadable on-device engine) status, in Settings and on the coach screen. Never name the underlying AI model."),
    ("pack", "Offline analysis pack (downloadable on-device engine). Never name the underlying AI model."),
]

DESC = {
    "appTitle": "App name. Do not translate.",
    "backToDashboard": BUTTON + " Goes back to the home screen.",
    "pedagogicalEstimate": "Badge next to the estimated score: the score is an estimate made for teaching, not an official result.",
    "notOfficial": "Label under an estimated score. Must make clear the score is not an official TOEFL score.",
    "bandScale": "Shown right after a band score, e.g. '4.5 / 6.0'. Keep it as written: scores are shown with a decimal point in every language.",
    "approxTotal": "Estimated total on the 0-120 scale. {score} is a number such as 86+.",
    "cefrLevel": "CEFR level (A1 to C2) of the learner. {cefr} is the level code; translate 'CEFR' with the local acronym (e.g. CECRL in French) if there is one.",
    "levelN": "Difficulty level of an exercise, from 1 to 5.",
    "levelOutOf5": "Very short: current level of a skill out of 5, in a small tile.",
    "adaptive": "Small badge: the exercise adapts to the learner's level.",
    "quitTitle": "Dialog title when leaving an exercise before the end.",
    "quitBody": "Dialog text when leaving an exercise before the end.",
    "quitLeave": BUTTON + " Leaves the exercise.",
    "quitStay": BUTTON + " Stays in the exercise.",
    "loadError": "Error message when the exercises could not be loaded.",
    "homeKicker": "Small line above the greeting on the home screen. Keep 'TOEFL MASTER'.",
    "hello": "Greeting on the home screen. {name} is the learner's first name.",
    "helloNoName": "Greeting on the home screen when no first name is set.",
    "streakDays": "Number of consecutive study days, in a small pill with a flame icon.",
    "streakSemantics": "Screen reader text for the study streak pill.",
    "dualScore": "Title of the home card showing the band score (1-6) and the 0-120 estimate.",
    "noScoreYet": "Home card text before the first diagnostic.",
    "startFreeTest": BUTTON + " Starts the free diagnostic test.",
    "planTitle": "Title of the 7-day study plan card. 'AI' may be translated with the local abbreviation.",
    "planDayFocus": "Today's focus in the 7-day plan. {day} is 1 to 7; {skill} is a skill name (Reading, Listening, Writing or Speaking).",
    "planDone": "Shown when every day of the 7-day plan is done.",
    "continueToday": BUTTON + " Continues today's study session.",
    "newPlan": BUTTON + " Creates a new 7-day plan.",
    "noPlan": "Shown in the plan card before the diagnostic.",
    "skillBreakdown": "Section title: scores per skill.",
    "viewStats": "Link to the statistics tab.",
    "notAssessed": "Shown instead of a score when a skill has not been tested yet: 2 or 3 words.",
    "markDayDone": BUTTON + " Marks a day of the plan as done.",
    "planProgress": "Screen reader label of the 7-day plan progress bar.",
    "practiceTitle": "Title of the practice tab.",
    "practiceSubtitle": "Subtitle of the practice tab.",
    "modeGuided": "Practice mode with hints and explanations (segmented button).",
    "modeTimed": "Practice mode with official timing (segmented button).",
    "guidedHelp": "Explains guided mode, under the mode selector.",
    "timedHelp": "Explains timed mode, under the mode selector. 'Module 1' and 'Module 2' are the official section parts.",
    "startSection": BUTTON + " Starts a full timed section. {skill} is a skill name.",
    "sectionLength": "Length of a timed section. {minutes} and {items} are numbers.",
    "coachBadge": "Badge on tasks corrected by the AI coach.",
    "questionOf": "Progress inside an exercise, e.g. 'Question 2 of 5'.",
    "showHint": BUTTON + " Reveals a hint in guided mode.",
    "hint": "Title of the hint box.",
    "answerCorrect": "Feedback after checking a correct answer: 1 or 2 words.",
    "answerIncorrect": "Feedback after checking a wrong answer: 1 or 2 words, kind tone.",
    "explanation": "Title of the box explaining the right answer.",
    "blockerLabel": "Under an explanation: the weakness this question trains. {blocker} is a blocker name.",
    "checkAnswer": BUTTON + " Checks the selected answer.",
    "seeResults": BUTTON + " Opens the results at the end of an exercise.",
    "timeLeft": "Screen reader label of the countdown timer.",
    "completeWordsInstruction": "Instruction for the 'Complete the Words' task. The text itself stays in English.",
    "gapSemantics": "Screen reader label of a gap in 'Complete the Words'. {start} is the beginning of the English word, e.g. 'bea'.",
    "playAudio": BUTTON + " Plays the recording.",
    "pauseAudio": BUTTON + " Pauses the recording.",
    "replayAudio": BUTTON + " Plays the recording again.",
    "listenOnce": "Note under the audio player in timed mode.",
    "speedLabel": "Playback speed, e.g. 'Speed 0.75x'. {value} is a decimal number.",
    "viewTranscript": BUTTON + " Shows the written script of the recording (guided mode only).",
    "hideTranscript": BUTTON + " Hides the written script.",
    "listenFirst": "Shown before the questions of a listening task.",
    "nowPlaying": "State of the audio player while it plays.",
    "audioDone": "State of the audio player at the end.",
    "ttsUnavailable": "Error when the phone cannot read the script aloud. 'Text-to-speech' is the phone setting of that name.",
    "buildSentenceInstruction": "Instruction for 'Build a Sentence'. The words themselves stay in English.",
    "clearAnswer": BUTTON + " Removes the words placed so far.",
    "itemOf": "Progress inside an exercise, e.g. 'Item 2 of 5'.",
    "yourAnswer": "Label above the learner's answer in the review.",
    "correctAnswer": "Label above the right answer in the review.",
    "noAnswer": "Shown when the learner gave no answer.",
    "wordCount": "Live word count under the writing area.",
    "wordTarget": "Word count against the target, e.g. '85 / 100 words'. {count} is written so far, {words} the target.",
    "draftSaved": "Small note: the draft is saved on the phone.",
    "submitToCoach": BUTTON + " Sends a written or spoken answer for correction.",
    "emailTo": "Label of the 'To' line of an email (task 'Write an Email').",
    "emailSubject": "Label of the 'Subject' line of an email.",
    "inYourEmail": "Before the list of things the email must do.",
    "writeHere": "Placeholder in the empty writing area. The learner writes in English.",
    "professorQuestion": "Label under the professor's name in 'Academic Discussion'.",
    "classmates": "Title above the classmates' posts in 'Academic Discussion'.",
    "analysing": "Shown while an answer is being analysed.",
    "analysingHint": "Note under the analysis message.",
    "submitEmptyTitle": "Dialog title before sending a short answer.",
    "submitEmptyBody": "Dialog text before sending a short answer.",
    "repeatInstruction": "Instruction for 'Listen and Repeat'.",
    "sentenceOf": "Progress in 'Listen and Repeat', e.g. 'Sentence 3 of 7'.",
    "listenNow": "Shown while a sentence is being played.",
    "recordingTapToFinish": "Shown while recording; tapping stops it.",
    "sttReady": "Status: the phone's speech recognition works offline.",
    "sttUnavailable": "Error when speech recognition cannot run. The learner speaks English, so the English offline pack is needed.",
    "weHeard": "Label above what speech recognition understood.",
    "missingWords": "Label above the words the learner did not say.",
    "nothingHeard": "Shown when speech recognition understood nothing.",
    "interviewInstruction": "Instruction for 'Take an Interview'.",
    "getReady": "Shown just before recording starts.",
    "repeatScore": "Score of one repeated sentence, out of 5.",
    "modelAnswer": "Title of the example answer (in English).",
    "resultsTitle": "Title of the results screen.",
    "pointsOutOf": "Points scored, e.g. '4 / 5'.",
    "estimatedBand": "Label of the estimated band score (1-6) on the results screen.",
    "levelUp": "After an exercise: the level goes up. {level} is 1 to 5.",
    "levelDown": "After an exercise: the level goes down, said kindly.",
    "levelSame": "After an exercise: the level stays the same.",
    "reviewAnswers": "Section title on the results screen.",
    "practiseAgain": BUTTON + " Starts the same kind of exercise again.",
    "allCorrect": "Shown when every answer is right.",
    "feedbackTitle": "Title of the coach feedback screen.",
    "onDeviceBadge": "Badge: this feedback was made by the offline analysis pack. Never name the AI model.",
    "rulesBadge": "Badge: this feedback was made by the rule-based rubric (no AI).",
    "taskScore": "Score of a writing or speaking task on the official 0-5 task scale.",
    "whatWentWell": "Feedback section title: strengths.",
    "priorityImprovements": "Feedback section title: the 2 or 3 most important things to improve.",
    "modelReformulation": "Feedback section title: the learner's answer rewritten in better English.",
    "copy": BUTTON + " Copies the text.",
    "copied": "Confirmation after copying.",
    "addToPlan": BUTTON + " Adds the feedback's priorities to the study plan.",
    "addedToPlan": "Confirmation after adding priorities to the plan.",
    "coachUnavailable": "Error when no correction method is available. 'Rule-based fallback' is the name of a setting.",
    "openSettings": BUTTON + " Opens the settings.",
    "feedbackLanguageNote": "Note under the model answer, which stays in English.",
    "coachTitle": "Title of the coach tab.",
    "coachIntro": "Introduction on the coach tab.",
    "usingRules": "Note while the offline pack is not ready.",
    "coachedTasks": "Section title: tasks corrected by the coach.",
    "recurringBlockers": "Section title: the learner's recurring weaknesses.",
    "noBlockers": "Shown when no recurring weakness has been found.",
    "recentFeedback": "Section title: latest feedback.",
    "noFeedback": "Shown before the first corrected task.",
    "downloadModel": BUTTON + " Downloads the offline analysis pack.",
    "welcomeTitle": "Title of the first screen after signing in.",
    "welcomeBody": "Text of the first screen after signing in.",
    "yourName": "Label of the first-name field.",
    "diagnosticKicker": "Small uppercase badge, e.g. '30 MIN CONDENSED'. {minutes} is a number. Uppercase if your script has it.",
    "diagnosticCardTitle": "Title of the free diagnostic card.",
    "diagnosticCardBody": "Text of the free diagnostic card. Keep the skill names as in your 'skill' translations.",
    "skipForNow": BUTTON + " Skips the diagnostic.",
    "plansTitle": "Section title: subscription plans.",
    "mostPopular": "Badge on the recommended plan.",
    "comingSoon": "Badge: not available yet.",
    "currentPlan": "Badge on the learner's current plan.",
    "diagnosticTitle": "Title of the diagnostic test screen.",
    "partOf": "Progress in the diagnostic, e.g. 'Part 2 of 4'.",
    "diagnosticSaving": "Shown while the diagnostic results are computed.",
    "baselineTitle": "Title of the diagnostic results: the learner's starting level.",
    "diagnosticComplete": "Badge at the top of the diagnostic results.",
    "priorityBlocker": "Label of the main weakness found by the diagnostic.",
    "generatePlan": BUTTON + " Creates the 7-day plan from the diagnostic.",
    "planGenerated": "Confirmation that the 7-day plan was created.",
    "startingLevels": "Note: starting levels were set from the diagnostic.",
    "statsTitle": "Title of the statistics tab.",
    "scoreEvolution": "Chart title: score over time.",
    "last30Days": "Chart period.",
    "notEnoughData": "Shown when there is not enough data for the chart.",
    "skillMastery": "Section title: level in each skill.",
    "recentSessions": "Section title: latest sessions.",
    "noSessions": "Shown before the first session.",
    "today": "Relative date in a list.",
    "yesterday": "Relative date in a list.",
    "targetBand": "Target band score line on the chart, e.g. 'Target 5.0'.",
    "chartSemantics": "Screen reader description of the score chart. {band} is the latest score.",
    "settingsTitle": "Title of the settings tab.",
    "offlineCoach": "Settings section title for the offline analysis pack. Never name the AI model.",
    "modelSize": "Download size, e.g. '3.7 GB'. Use the local abbreviation for gigabytes.",
    "wifiOnly": "Settings switch: download only on Wi-Fi.",
    "verifyModel": BUTTON + " Checks the downloaded pack.",
    "removeModel": BUTTON + " Deletes the downloaded pack.",
    "removeModelConfirm": "Dialog text before deleting the pack.",
    "preferences": "Settings section title.",
    "language": "Settings row and picker title: interface language.",
    "languageSystem": "First choice of the language picker: follow the phone's language.",
    "displayName": "Settings row: the learner's first name.",
    "reminderTime": "Settings row: time of the daily study reminder.",
    "reminderNote": "Note under the reminder setting.",
    "ruleFallback": "Settings switch: correct answers with the rule-based rubric when the offline pack cannot.",
    "ruleFallbackHint": "Explanation under the rule-based fallback switch.",
    "targetScore": "Settings row: target band score.",
    "about": "Settings section title.",
    "versionLabel": "App version, e.g. 'Version 1.0.0'.",
    "trademark": "Legal notice required on the login and settings screens. Keep the meaning exact: the app is independent and not endorsed by ETS; TOEFL and TOEFL iBT stay as written.",
    "estimateDisclaimer": "Legal note: the scores are estimates, not official TOEFL scores. Keep the meaning exact.",
    "retakeDiagnostic": BUTTON + " Starts the diagnostic again.",
    "resetProgress": BUTTON + " Deletes all progress.",
    "resetConfirm": "Dialog text before deleting all progress.",
    "resetAction": BUTTON + " Confirms deleting all progress.",
    "moduleLabel": "Part of a timed section, e.g. 'Module 1'.",
    "adaptiveEasier": "Badge: Module 2 is easier, based on Module 1.",
    "adaptiveHarder": "Badge: Module 2 is harder, based on Module 1.",
    "adaptiveSame": "Badge: Module 2 stays at the same level.",
    "moduleComplete": "Shown at the end of a module, e.g. 'Module 1 complete'.",
    "module2Intro": "Shown before Module 2.",
    "sectionComplete": "Title at the end of a timed section.",
    "sectionBand": "Score label for a section. {skill} is a skill name.",
    "showTable": BUTTON + " Shows the chart data as a table (accessibility).",
    "showChart": BUTTON + " Shows the chart again.",
    "progressHeader": "Settings section title.",
    "modelChoiceLabel": "Settings: choice between the Standard and Compact packs.",
    "nameNotSet": "Shown when no first name is set.",
    "actionSave": BUTTON + " Saves.",
    "loginTagline": "Login screen, under the logo. Keep 'TOEFL iBT'.",
    "loginTitle": "Login screen card title: one word if possible.",
    "loginBody": "Login screen card text: why signing in with Google is required.",
    "loginBenefitSync": "Login screen, benefit 1 (with a cloud icon).",
    "loginBenefitPlan": "Login screen, benefit 2 (with a calendar icon).",
    "loginBenefitAlerts": "Login screen, benefit 3 (with a bell icon).",
    "loginOffline": "Login screen error when there is no internet connection.",
    "sessionExpired": "Login screen message when the server ended the session.",
    "accountHeader": "Settings section title: the learner's account and synchronisation.",
    "signInGoogle": "Google sign-in button. Use the wording Google uses in your language for 'Continue with Google' (it appears in Google's own sign-in screens).",
    "signInDev": "Developers only (debug builds). May stay in English.",
    "signInFailed": "Sign-in error. {reason} is a technical reason, often in English.",
    "signOut": BUTTON + " Signs out.",
    "signOutPending": "Dialog before signing out when some results have not been uploaded.",
    "signOutAnyway": BUTTON + " Signs out despite unsent results.",
    "deleteAccount": BUTTON + " Deletes the account (red).",
    "deleteAccountConfirm": "Dialog text before deleting the account.",
    "deleteAccountFailed": "Error when the account could not be deleted.",
    "resetNeedsNetwork": "Error: resetting progress needs the internet.",
    "notificationsTitle": "Title of the notifications screen.",
    "notificationsEmpty": "Shown when there are no notifications.",
    "notificationsSemantics": "Screen reader label of the bell button with the unread count.",
    "bannerOpen": BUTTON + " In the banner at the top of the screen: opens the new content.",
    "newContentTitle": "Banner title when new exercises or lessons arrive.",
    "newContentBody": "Banner text when new exercises or lessons arrive.",
    "coursesTitle": "Title of the lessons screen.",
    "coursesEmpty": "Shown when no lesson has been downloaded yet.",
    "coursesEntry": "Card title on the practice tab, opens the lessons.",
    "coursesEntryCount": "Card text under 'Lessons & Methods'.",
    "mostPopular": "Badge on the recommended plan.",
}

SELECTOR = re.compile(r"(?:=\d+|zero|one|two|few|many|other)\s*$")


def placeholder_names(value):
    """Names of the {placeholders} in an ICU message, without the plural
    branches such as =0{Notifications}."""
    names = set()
    for m in re.finditer(r"\{(\w+)(,|\})", value):
        if SELECTOR.search(value[: m.start()]):
            continue
        names.add(m.group(1))
    return names


def main():
    data = json.loads(ARB.read_text(encoding="utf-8"))
    out, added, missing = {}, 0, []
    for key, value in data.items():
        if key.startswith("@") and not key.startswith("@@"):
            continue  # written right after its key below
        out[key] = value
        if key.startswith("@@"):
            continue
        meta = dict(data.get("@" + key, {}))
        if "description" not in meta:
            desc = DESC.get(key) or next(
                (d for p, d in PREFIX if key.startswith(p)), None
            )
            if desc is None:
                missing.append(key)
            else:
                meta = {"description": desc, **meta}
                added += 1
        # Declare every placeholder, and only real ones (gen-l10n infers
        # the others as Object).
        names = placeholder_names(value)
        if names or "placeholders" in meta:
            old = meta.get("placeholders", {})
            meta["placeholders"] = {n: old.get(n, {}) for n in sorted(names)}
            if not meta["placeholders"]:
                del meta["placeholders"]
        if meta:
            out["@" + key] = meta
    ARB.write_text(
        json.dumps(out, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    print(f"added {added} descriptions")
    if missing:
        print("no description for:", ", ".join(missing))


if __name__ == "__main__":
    main()
