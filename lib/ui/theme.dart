import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Brand colours from the "TOEFL MASTER Academic" design system.
abstract final class Brand {
  static const royal = Color(0xFF1D4ED8);
  static const onRoyal = Color(0xFFFFFFFF);
  static const royalTint = Color(0xFFEFEFFF);
  static const onRoyalTint = Color(0xFF002682);
  static const success = Color(0xFF15803D);
  static const successTint = Color(0xFFDCFCE7);
  static const amberTint = Color(0xFFFEF3C7);
  static const onAmberTint = Color(0xFF92400E);
}

/// Spacing, radius and motion tokens.
abstract final class Space {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const page = 16.0;
}

abstract final class Radii {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
}

abstract final class Motion {
  static const stateChange = Duration(milliseconds: 120);
  static const surfaceEnter = Duration(milliseconds: 220);
  static const enterCurve = Cubic(0.2, 0, 0, 1);

  /// A gauge filling up to its value: progress bars, rings, scores.
  static const gauge = Duration(milliseconds: 700);
  static const gaugeCurve = Curves.easeOutCubic;

  /// One countdown tick: timer rings move continuously from second to
  /// second.
  static const tick = Duration(seconds: 1);

  /// [duration], or none when the phone asks for reduced motion.
  static Duration of(BuildContext context, Duration duration) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false
      ? Duration.zero
      : duration;
}

/// Extra colours that Material's scheme has no slot for.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.success,
    required this.successTint,
    required this.amber,
    required this.amberTint,
    required this.royal,
    required this.royalTint,
    required this.onRoyalTint,
    required this.chartLine,
  });

  final Color success;
  final Color successTint;
  final Color amber;
  final Color amberTint;
  final Color royal;
  final Color royalTint;
  final Color onRoyalTint;

  /// Series colour for charts, checked for contrast and chroma per mode.
  final Color chartLine;

  static const light = AppColors(
    success: Brand.success,
    successTint: Brand.successTint,
    amber: Brand.onAmberTint,
    amberTint: Brand.amberTint,
    royal: Brand.royal,
    royalTint: Brand.royalTint,
    onRoyalTint: Brand.onRoyalTint,
    chartLine: Brand.royal,
  );

  static const dark = AppColors(
    success: Color(0xFF6DD58C),
    successTint: Color(0xFF0F3D21),
    amber: Color(0xFFFCD38D),
    amberTint: Color(0xFF4A2F06),
    royal: Color(0xFFB7C4FF),
    royalTint: Color(0xFF1E2A5C),
    onRoyalTint: Color(0xFFDCE1FF),
    chartLine: Color(0xFF6D8BFF),
  );

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      success: l(success, other.success),
      successTint: l(successTint, other.successTint),
      amber: l(amber, other.amber),
      amberTint: l(amberTint, other.amberTint),
      royal: l(royal, other.royal),
      royalTint: l(royalTint, other.royalTint),
      onRoyalTint: l(onRoyalTint, other.onRoyalTint),
      chartLine: l(chartLine, other.chartLine),
    );
  }
}

extension ThemeX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  AppColors get brand => Theme.of(this).extension<AppColors>()!;
}

/// Numbers (scores, timers) use Source Code Pro with tabular figures.
/// [base] with digits of equal width, for numbers inside a sentence
/// ("33 / 60 XP today"): the monospaced face is kept for bare figures.
TextStyle? figures(TextStyle? base, {Color? color}) => base?.copyWith(
  color: color,
  fontFeatures: const [FontFeature.tabularFigures()],
);

TextStyle monoStyle(BuildContext context, {double size = 13, Color? color}) =>
    TextStyle(
      fontFamily: 'SourceCodePro',
      fontWeight: FontWeight.w600,
      fontSize: size,
      height: 18 / 13,
      color: color ?? context.colors.onSurface,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

abstract final class AppTheme {
  /// Screenshot tests only: test runs have no system fonts, so they name the
  /// phone's fonts (Roboto, then Noto for other scripts) explicitly.
  static String? debugSystemFont;
  static List<String>? debugFontFallback;

  static const _light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF0037B0),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF1D4ED8),
    onPrimaryContainer: Color(0xFFFFFFFF),
    secondary: Color(0xFF4D5B94),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFDCE1FF),
    onSecondaryContainer: Color(0xFF1D2C63),
    tertiary: Color(0xFF7F2500),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFA73400),
    onTertiaryContainer: Color(0xFFFFC9B7),
    error: Color(0xFFBA1A1A),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF93000A),
    surface: Color(0xFFFAF8FF),
    onSurface: Color(0xFF1A1B23),
    surfaceDim: Color(0xFFD9D9E5),
    surfaceBright: Color(0xFFFAF8FF),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF3F2FE),
    surfaceContainer: Color(0xFFEDEDF9),
    surfaceContainerHigh: Color(0xFFE8E7F3),
    surfaceContainerHighest: Color(0xFFE2E1ED),
    onSurfaceVariant: Color(0xFF434655),
    outline: Color(0xFF747686),
    outlineVariant: Color(0xFFC4C5D7),
    inverseSurface: Color(0xFF2E3039),
    onInverseSurface: Color(0xFFF0F0FB),
    inversePrimary: Color(0xFFB7C4FF),
  );

  static const _dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFB7C4FF),
    onPrimary: Color(0xFF002682),
    primaryContainer: Color(0xFF1D4ED8),
    onPrimaryContainer: Color(0xFFCAD3FF),
    secondary: Color(0xFFB7C4FF),
    onSecondary: Color(0xFF1D2C63),
    secondaryContainer: Color(0xFF35437B),
    onSecondaryContainer: Color(0xFFA4B2F1),
    tertiary: Color(0xFFFFB59C),
    onTertiary: Color(0xFF5C1900),
    tertiaryContainer: Color(0xFFA73400),
    onTertiaryContainer: Color(0xFFFFC9B7),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF11131B),
    onSurface: Color(0xFFE2E1ED),
    surfaceDim: Color(0xFF11131B),
    surfaceBright: Color(0xFF373942),
    surfaceContainerLowest: Color(0xFF0C0E16),
    surfaceContainerLow: Color(0xFF1A1B23),
    surfaceContainer: Color(0xFF1E1F27),
    surfaceContainerHigh: Color(0xFF282932),
    surfaceContainerHighest: Color(0xFF33343D),
    onSurfaceVariant: Color(0xFFC4C5D7),
    outline: Color(0xFF8E90A0),
    outlineVariant: Color(0xFF434655),
    inverseSurface: Color(0xFFE2E1ED),
    onInverseSurface: Color(0xFF2E3039),
    inversePrimary: Color(0xFF2151DA),
  );

  /// [brandFonts] false uses the phone's font everywhere, for languages
  /// whose alphabet Jost and Instrument Sans do not fully cover.
  static ThemeData light({bool brandFonts = true}) =>
      _build(_light, AppColors.light, brandFonts);
  static ThemeData dark({bool brandFonts = true}) =>
      _build(_dark, AppColors.dark, brandFonts);

  static TextTheme _text(Color on, Color variant, bool brandFonts) {
    TextStyle jost(double size, double height, FontWeight w, double ls) =>
        TextStyle(
          fontFamily: brandFonts ? 'Jost' : debugSystemFont,
          fontFamilyFallback: debugFontFallback,
          fontSize: size,
          height: height / size,
          fontWeight: w,
          letterSpacing: ls,
          color: on,
        );
    TextStyle sans(
      double size,
      double height,
      FontWeight w,
      double ls, [
      Color? c,
    ]) => TextStyle(
      fontFamily: brandFonts ? 'InstrumentSans' : debugSystemFont,
      fontFamilyFallback: debugFontFallback,
      fontSize: size,
      height: height / size,
      fontWeight: w,
      letterSpacing: ls,
      color: c ?? on,
    );
    return TextTheme(
      displayLarge: jost(36, 42, FontWeight.w700, -0.5),
      displayMedium: jost(28, 34, FontWeight.w700, -0.3),
      displaySmall: jost(28, 34, FontWeight.w700, -0.3),
      headlineLarge: jost(24, 30, FontWeight.w700, -0.25),
      headlineMedium: jost(20, 26, FontWeight.w600, -0.15),
      headlineSmall: jost(20, 26, FontWeight.w600, -0.15),
      titleLarge: jost(18, 24, FontWeight.w600, 0),
      titleMedium: sans(16, 22, FontWeight.w600, 0),
      titleSmall: sans(14, 20, FontWeight.w600, 0.1),
      bodyLarge: sans(16, 24, FontWeight.w400, 0),
      bodyMedium: sans(14, 20, FontWeight.w400, 0),
      bodySmall: sans(12, 16, FontWeight.w400, 0.2, variant),
      labelLarge: sans(14, 20, FontWeight.w600, 0.1),
      labelMedium: sans(12, 16, FontWeight.w600, 0.25),
      labelSmall: sans(12, 14, FontWeight.w600, 0.3),
    );
  }

  static ThemeData _build(ColorScheme c, AppColors brand, bool brandFonts) {
    final text = _text(c.onSurface, c.onSurfaceVariant, brandFonts);
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(Radii.md),
    );
    const buttonPadding = EdgeInsets.symmetric(
      horizontal: Space.xl,
      vertical: Space.md,
    );
    final royal = c.brightness == Brightness.light ? Brand.royal : c.primary;
    final onRoyal = c.brightness == Brightness.light
        ? Brand.onRoyal
        : c.onPrimary;
    return ThemeData(
      useMaterial3: true,
      colorScheme: c,
      scaffoldBackgroundColor: c.surface,
      fontFamily: brandFonts ? 'InstrumentSans' : debugSystemFont,
      fontFamilyFallback: debugFontFallback,
      textTheme: text,
      extensions: [brand],
      appBarTheme: AppBarTheme(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: c.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
        systemOverlayStyle: c.brightness == Brightness.light
            ? SystemUiOverlayStyle.dark
            : SystemUiOverlayStyle.light,
        shape: Border(bottom: BorderSide(color: c.outlineVariant)),
      ),
      cardTheme: CardThemeData(
        color: c.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.lg),
          side: BorderSide(color: c.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: royal,
          foregroundColor: onRoyal,
          disabledBackgroundColor: c.surfaceContainerHigh,
          shape: buttonShape,
          padding: buttonPadding,
          minimumSize: const Size(64, 48),
          textStyle: text.labelLarge,
          animationDuration: Motion.stateChange,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: royal,
          side: BorderSide(color: c.outlineVariant),
          shape: buttonShape,
          padding: buttonPadding,
          minimumSize: const Size(64, 48),
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: royal,
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surfaceContainerLowest,
        contentPadding: const EdgeInsets.all(Space.lg),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.md),
          borderSide: BorderSide(color: c.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.md),
          borderSide: BorderSide(color: c.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.md),
          borderSide: BorderSide(color: royal, width: 2),
        ),
        hintStyle: text.bodyLarge?.copyWith(color: c.outline),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        indicatorColor: brand.royalTint,
        elevation: 0,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => text.labelSmall?.copyWith(
            color: s.contains(WidgetState.selected)
                ? royal
                : c.onSurfaceVariant,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            color: s.contains(WidgetState.selected)
                ? royal
                : c.onSurfaceVariant,
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? onRoyal : c.outline,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? royal
              : c.surfaceContainerHighest,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: royal,
        linearTrackColor: c.surfaceContainer,
        circularTrackColor: c.surfaceContainer,
      ),
      dividerTheme: DividerThemeData(
        color: c.outlineVariant,
        space: 1,
        thickness: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: c.surfaceContainerLowest,
        side: BorderSide(color: c.outlineVariant),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.sm),
        ),
        labelStyle: text.labelLarge,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.md),
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
