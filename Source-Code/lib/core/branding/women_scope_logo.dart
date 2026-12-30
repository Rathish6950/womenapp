import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';

class WomenScopeLogo extends StatelessWidget {
  const WomenScopeLogo({
    super.key,
    this.markSize = 40,
  });

  final double markSize;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      label: 'WomenScope logo',
      image: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(
            child: CustomPaint(
              size: Size.square(markSize),
              painter: const _ScopeMarkPainter(),
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          ExcludeSemantics(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Women',
                    style: TextStyle(color: colorScheme.onSurface),
                  ),
                  TextSpan(
                    text: 'Scope',
                    style: TextStyle(color: colorScheme.primary),
                  ),
                ],
              ),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class WomenScopeMark extends StatelessWidget {
  const WomenScopeMark({
    super.key,
    this.size = 56,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'WomenScope brand mark',
      image: true,
      child: ExcludeSemantics(
        child: CustomPaint(
          size: Size.square(size),
          painter: const _ScopeMarkPainter(),
        ),
      ),
    );
  }
}

class _ScopeMarkPainter extends CustomPainter {
  const _ScopeMarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width, size.height) / 48;
    canvas
      ..save()
      ..translate((size.width - 48 * scale) / 2, (size.height - 48 * scale) / 2)
      ..scale(scale);

    final bounds = Rect.fromLTWH(0, 0, 48, 48);
    canvas.drawRRect(
      RRect.fromRectAndRadius(bounds, const Radius.circular(AppRadii.medium)),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.deepPurple, AppColors.purple],
        ).createShader(bounds),
    );

    canvas.drawCircle(
      const Offset(24, 24),
      15,
      Paint()
        ..color = AppColors.logoHighlight
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final monogram = Path()
      ..moveTo(13, 18)
      ..lineTo(17, 30)
      ..lineTo(23, 21)
      ..lineTo(29, 30)
      ..lineTo(35, 18);
    canvas.drawPath(
      monogram,
      Paint()
        ..color = AppColors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawCircle(
      const Offset(35, 13),
      2,
      Paint()..color = AppColors.lavender,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ScopeMarkPainter oldDelegate) => false;
}
