import 'dart:ui';
import 'package:material_ui/material_ui.dart';

class AppColors {
  final bool isDark;
  final Color scaffoldBg;
  final Color bgTop;
  final Color bgBottom;
  final Color surface;
  final Color glassFill;
  final Color glassBorder;
  final Color primary;
  final Color primaryBright;
  final Color primarySoft;
  final Color accent;
  final Color olive;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color danger;
  final Color warning;
  final Color navBg;
  final Color divider;
  final Color chipBg;
  final Color imageBg;
  final Color shadow;

  const AppColors({
    required this.isDark,
    required this.scaffoldBg,
    required this.bgTop,
    required this.bgBottom,
    required this.surface,
    required this.glassFill,
    required this.glassBorder,
    required this.primary,
    required this.primaryBright,
    required this.primarySoft,
    required this.accent,
    required this.olive,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.danger,
    required this.warning,
    required this.navBg,
    required this.divider,
    required this.chipBg,
    required this.imageBg,
    required this.shadow,
  });

  static const light = AppColors(
    isDark: false,
    scaffoldBg: Color(0xFFEAF0E7),
    bgTop: Color(0xFFF4F7F2),
    bgBottom: Color(0xFFD7E2D2),
    surface: Color(0xFFFBFDF9),
    glassFill: Color(0xC9FFFFFF),
    glassBorder: Color(0xB8FFFFFF),
    primary: Color(0xFF285436),
    primaryBright: Color(0xFF4F8354),
    primarySoft: Color(0xFFD2E2CC),
    accent: Color(0xFF6B9A68),
    olive: Color(0xFF3E5E36),
    textPrimary: Color(0xFF17261C),
    textSecondary: Color(0xFF4B6150),
    textMuted: Color(0xFF758A79),
    danger: Color(0xFFB8544B),
    warning: Color(0xFFC48B3B),
    navBg: Color(0xDDF4F8F2),
    divider: Color(0xFFD3DFCE),
    chipBg: Color(0xFFEFF4EC),
    imageBg: Color(0xFFDCE4DA),
    shadow: Color(0x161E3A26),
  );

  static const dark = AppColors(
    isDark: true,
    scaffoldBg: Color(0xFF0E1B14),
    bgTop: Color(0xFF13251B),
    bgBottom: Color(0xFF0B1510),
    surface: Color(0xFF172B20),
    glassFill: Color(0x1AFFFFFF),
    glassBorder: Color(0x28D4E6D0),
    primary: Color(0xFFA7CDA0),
    primaryBright: Color(0xFF78AC73),
    primarySoft: Color(0x2E78AC73),
    accent: Color(0xFF9AC294),
    olive: Color(0xFF5D8958),
    textPrimary: Color(0xFFECF3EA),
    textSecondary: Color(0xFFB0C5B2),
    textMuted: Color(0xFF7B9480),
    danger: Color(0xFFE1837A),
    warning: Color(0xFFE2B466),
    navBg: Color(0xE6101F17),
    divider: Color(0x24B8D4B2),
    chipBg: Color(0xFF1D3327),
    imageBg: Color(0xFF21372B),
    shadow: Color(0x45000000),
  );

  static AppColors of(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return brightness == Brightness.dark ? dark : light;
  }
}

class AppTheme {
  static ThemeData lightTheme() {
    const c = AppColors.light;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: c.scaffoldBg,
      colorScheme: ColorScheme.light(
        primary: c.primary,
        secondary: c.accent,
        surface: c.surface,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: c.textPrimary,
      ),
      fontFamily: 'sans-serif',
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: c.textPrimary,
        centerTitle: false,
      ),
      dividerColor: c.divider,
      splashColor: c.primarySoft.withValues(alpha: 0.4),
      highlightColor: Colors.transparent,
      textTheme: TextTheme(
        displaySmall: TextStyle(
          color: c.textPrimary,
          fontSize: 30,
          fontWeight: FontWeight.w600,
          height: 1.15,
          letterSpacing: -0.5,
        ),
        headlineSmall: TextStyle(
          color: c.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          color: c.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: TextStyle(
          color: c.textSecondary,
          fontSize: 14,
          height: 1.45,
        ),
        bodySmall: TextStyle(
          color: c.textMuted,
          fontSize: 12,
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    const c = AppColors.dark;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: c.scaffoldBg,
      colorScheme: ColorScheme.dark(
        primary: c.primary,
        secondary: c.accent,
        surface: c.surface,
        onPrimary: const Color(0xFF0E1B14),
        onSecondary: const Color(0xFF0E1B14),
        onSurface: c.textPrimary,
      ),
      fontFamily: 'sans-serif',
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: c.textPrimary,
        centerTitle: false,
      ),
      dividerColor: c.divider,
      splashColor: c.primarySoft.withValues(alpha: 0.4),
      highlightColor: Colors.transparent,
      textTheme: TextTheme(
        displaySmall: TextStyle(
          color: c.textPrimary,
          fontSize: 30,
          fontWeight: FontWeight.w600,
          height: 1.15,
          letterSpacing: -0.5,
        ),
        headlineSmall: TextStyle(
          color: c.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          color: c.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: TextStyle(
          color: c.textSecondary,
          fontSize: 14,
          height: 1.45,
        ),
        bodySmall: TextStyle(
          color: c.textMuted,
          fontSize: 12,
        ),
      ),
    );
  }
}

/// Soft botanical background canvas blending light sage glass and dark forest emerald moods.
class BotanicalBackground extends StatelessWidget {
  final Widget child;
  const BotanicalBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: c.isDark
                    ? const [
                        Color(0xFF14271D),
                        Color(0xFF0E1C14),
                        Color(0xFF0A140F),
                      ]
                    : const [
                        Color(0xFFF6F8F4),
                        Color(0xFFE6EFE2),
                        Color(0xFFD5E2D0),
                      ],
              ),
            ),
          ),
        ),
        if (c.isDark)
          Positioned.fill(
            child: Opacity(
              opacity: 0.24,
              child: Image.asset(
                'assets/images/dark_ambient.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
        // Soft ambient botanical glow orbs
        Positioned(
          top: -90,
          right: -70,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: c.isDark
                  ? const Color(0x285B9A5D)
                  : const Color(0x45A8C79F),
            ),
          ),
        ),
        Positioned(
          bottom: 110,
          left: -95,
          child: Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: c.isDark
                  ? const Color(0x22407A4B)
                  : const Color(0x3DB9D4AF),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

/// Frosted glass card inspired by the soft sage & dark emerald reference designs.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color? color;
  final Color? borderColor;
  final double blur;
  final VoidCallback? onTap;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 22,
    this.color,
    this.borderColor,
    this.blur = 14,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final radius = BorderRadius.circular(borderRadius);
    final card = ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: color ?? c.glassFill,
            borderRadius: radius,
            border: Border.all(
              color: borderColor ?? c.glassBorder,
              width: 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: c.shadow,
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: card,
      ),
    );
  }
}

/// Minimalist custom vector triple-leaf logo emblem matching the Leafora aesthetic.
class LeafLogoMark extends StatelessWidget {
  final double size;
  final Color color;
  const LeafLogoMark({
    super.key,
    this.size = 44,
    this.color = const Color(0xFFDCECD5),
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _LeafMarkPainter(color),
    );
  }
}

class _LeafMarkPainter extends CustomPainter {
  final Color color;
  _LeafMarkPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = (w * 0.048).clamp(1.4, 3.0)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Center upright leaf
    final centerLeaf = Path()
      ..moveTo(w * 0.5, h * 0.78)
      ..cubicTo(w * 0.28, h * 0.58, w * 0.30, h * 0.24, w * 0.5, h * 0.12)
      ..cubicTo(w * 0.70, h * 0.24, w * 0.72, h * 0.58, w * 0.5, h * 0.78);
    canvas.drawPath(centerLeaf, stroke);

    // Center vein
    canvas.drawLine(
      Offset(w * 0.5, h * 0.86),
      Offset(w * 0.5, h * 0.25),
      stroke,
    );

    // Left leaf
    final leftLeaf = Path()
      ..moveTo(w * 0.5, h * 0.78)
      ..cubicTo(w * 0.24, h * 0.78, w * 0.10, h * 0.58, w * 0.14, h * 0.40)
      ..cubicTo(w * 0.32, h * 0.42, w * 0.44, h * 0.56, w * 0.5, h * 0.78);
    canvas.drawPath(leftLeaf, stroke);

    // Right leaf
    final rightLeaf = Path()
      ..moveTo(w * 0.5, h * 0.78)
      ..cubicTo(w * 0.76, h * 0.78, w * 0.90, h * 0.58, w * 0.86, h * 0.40)
      ..cubicTo(w * 0.68, h * 0.42, w * 0.56, h * 0.56, w * 0.5, h * 0.78);
    canvas.drawPath(rightLeaf, stroke);
  }

  @override
  bool shouldRepaint(covariant _LeafMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}
