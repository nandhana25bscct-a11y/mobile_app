import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SkillFlowLogo extends StatelessWidget {
  const SkillFlowLogo({super.key, this.size = 88});

  final double size;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Semantics(
      image: true,
      label: 'SkillFlow learning path logo',
      child: ExcludeSemantics(
        child: SizedBox.square(
          dimension: size,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [primary, const Color(0xFF42A5F5)],
              ),
              borderRadius: BorderRadius.circular(size * 0.28),
            ),
            child: CustomPaint(
              size: Size.square(size),
              painter: const _SkillFlowLogoPainter(),
            ),
          ),
        ),
      ),
    );
  }
}

class _SkillFlowLogoPainter extends CustomPainter {
  const _SkillFlowLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;
    final book = Path()
      ..moveTo(width * 0.16, height * 0.34)
      ..quadraticBezierTo(width * 0.34, height * 0.28, width * 0.5, height * 0.41)
      ..quadraticBezierTo(width * 0.66, height * 0.28, width * 0.84, height * 0.34)
      ..lineTo(width * 0.84, height * 0.69)
      ..quadraticBezierTo(width * 0.65, height * 0.63, width * 0.5, height * 0.76)
      ..quadraticBezierTo(width * 0.35, height * 0.63, width * 0.16, height * 0.69)
      ..close();
    canvas.drawPath(book, Paint()..color = Colors.white);

    final detailPaint = Paint()
      ..color = AppTheme.seed
      ..style = PaintingStyle.stroke
      ..strokeWidth = width * 0.035
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawLine(Offset(width * 0.5, height * 0.42), Offset(width * 0.5, height * 0.72), detailPaint);
    canvas.drawLine(Offset(width * 0.25, height * 0.45), Offset(width * 0.42, height * 0.49), detailPaint);
    canvas.drawLine(Offset(width * 0.58, height * 0.49), Offset(width * 0.75, height * 0.45), detailPaint);

    final flow = Path()
      ..moveTo(width * 0.25, height * 0.59)
      ..cubicTo(width * 0.37, height * 0.48, width * 0.43, height * 0.61, width * 0.54, height * 0.51)
      ..cubicTo(width * 0.64, height * 0.43, width * 0.69, height * 0.37, width * 0.76, height * 0.3);
    canvas.drawPath(flow, detailPaint);
    canvas.drawLine(Offset(width * 0.76, height * 0.3), Offset(width * 0.75, height * 0.4), detailPaint);
    canvas.drawLine(Offset(width * 0.76, height * 0.3), Offset(width * 0.66, height * 0.32), detailPaint);
  }

  @override
  bool shouldRepaint(covariant _SkillFlowLogoPainter oldDelegate) => false;
}
