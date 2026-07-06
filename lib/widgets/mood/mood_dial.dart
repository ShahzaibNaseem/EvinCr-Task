import 'dart:math' as math;
import 'package:flutter/material.dart';

class MoodState {
  final String label;
  final Color faceColor;
  final Color themeColor;
  final Widget faceWidget;
  final double angle;

  const MoodState({
    required this.label,
    required this.faceColor,
    required this.themeColor,
    required this.faceWidget,
    required this.angle,
  });
}

class MoodDial extends StatefulWidget {
  final double size;
  final double trackWidth;
  final double angle;
  final ValueChanged<double> onAngleChanged;
  final Function(MoodState state) onMoodChanged;

  const MoodDial({
    super.key,
    this.size = 280.0,
    this.trackWidth = 22.0,
    required this.angle,
    required this.onAngleChanged,
    required this.onMoodChanged,
  });

  @override
  State<MoodDial> createState() => _MoodDialState();
}

class _MoodDialState extends State<MoodDial> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _angleAnimation;
  double _startAngle = 0.0;
  double _targetAngle = 0.0;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _angleAnimation = _animController;
    _targetAngle = widget.angle;
  }

  @override
  void didUpdateWidget(MoodDial oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.angle != widget.angle && widget.angle != _targetAngle) {
      _animateToAngle(widget.angle);
    }
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _animateToAngle(double target) {
    _startAngle = _targetAngle;
    _targetAngle = target;

    double diff = _targetAngle - _startAngle;
    while (diff < -math.pi) {
      diff += 2 * math.pi;
    }
    while (diff > math.pi) {
      diff -= 2 * math.pi;
    }

    _angleAnimation = Tween<double>(
      begin: _startAngle,
      end: _startAngle + diff,
    ).animate(CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutBack,
    ));

    _animController.forward(from: 0.0).then((_) {
      double normalized = _targetAngle % (2 * math.pi);
      if (normalized < 0) {
        normalized += 2 * math.pi;
      }
      _targetAngle = normalized;
      widget.onAngleChanged(normalized);
    });
  }

  void _updateGesture(Offset localPosition) {
    if (_animController.isAnimating) {
      _animController.stop();
    }

    final double center = widget.size / 2;
    final double x = localPosition.dx - center;
    final double y = localPosition.dy - center;

    double angle = math.atan2(y, x) + math.pi / 2;
    if (angle < 0) {
      angle += 2 * math.pi;
    }

    _targetAngle = angle;
    widget.onAngleChanged(angle);
  }

  MoodState _getMoodForAngle(double angleRad) {
    final double deg = (angleRad * 180 / math.pi) % 360;

    if (deg >= 0 && deg < 90) {
      return MoodState(
        label: 'Calm',
        faceColor: const Color(0xFFF2D2C4),
        themeColor: const Color(0xFF818CF8),
        angle: 55 * math.pi / 180,
        faceWidget: _buildCalmFace(),
      );
    } else if (deg >= 90 && deg < 180) {
      return MoodState(
        label: 'Content',
        faceColor: const Color(0xFFFBBF24),
        themeColor: const Color(0xFFC084FC),
        angle: 135 * math.pi / 180,
        faceWidget: _buildContentFace(),
      );
    } else if (deg >= 180 && deg < 270) {
      return MoodState(
        label: 'Peaceful',
        faceColor: const Color(0xFFFED7AA),
        themeColor: const Color(0xFF4FD1C5),
        angle: 225 * math.pi / 180,
        faceWidget: _buildPeacefulFace(),
      );
    } else {
      return MoodState(
        label: 'Happy',
        faceColor: const Color(0xFFFDBA74),
        themeColor: const Color(0xFFF472B6),
        angle: 305 * math.pi / 180,
        faceWidget: _buildHappyFace(),
      );
    }
  }

  Widget _buildCalmFace() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          left: 10,
          bottom: 34,
          child: Container(
            width: 14,
            height: 14,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFFF79B0),
            ),
          ),
        ),
        Positioned(
          right: 10,
          bottom: 34,
          child: Container(
            width: 14,
            height: 14,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFFF79B0),
            ),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomPaint(
                  size: const Size(18, 8),
                  painter: _CurvePainter(isUpward: true, strokeWidth: 3.0),
                ),
                const SizedBox(width: 24),
                CustomPaint(
                  size: const Size(18, 8),
                  painter: _CurvePainter(isUpward: true, strokeWidth: 3.0),
                ),
              ],
            ),
            const SizedBox(height: 14),
            CustomPaint(
              size: const Size(10, 10),
              painter: _LipsPainter(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContentFace() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomPaint(
              size: const Size(18, 12),
              painter: _SquintEyePainter(isLeft: true),
            ),
            const SizedBox(width: 24),
            CustomPaint(
              size: const Size(18, 12),
              painter: _SquintEyePainter(isLeft: false),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          width: 26,
          height: 13,
          decoration: const BoxDecoration(
            color: Color(0xFF2D3748),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(13),
              bottomRight: Radius.circular(13),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPeacefulFace() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 8,
              height: 18,
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 32),
            Container(
              width: 8,
              height: 18,
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: 26,
          height: 13,
          decoration: const BoxDecoration(
            color: Color(0xFF1E293B),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(13),
              bottomRight: Radius.circular(13),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHappyFace() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomPaint(
              size: const Size(18, 8),
              painter: _CurvePainter(isUpward: true, strokeWidth: 3.0),
            ),
            const SizedBox(width: 24),
            CustomPaint(
              size: const Size(18, 8),
              painter: _CurvePainter(isUpward: true, strokeWidth: 3.0),
            ),
          ],
        ),
        const SizedBox(height: 16),
        CustomPaint(
          size: const Size(28, 8),
          painter: _CurvePainter(isUpward: false, strokeWidth: 4.5),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _angleAnimation,
      builder: (context, child) {
        final double currentAngle =
            _animController.isAnimating ? _angleAnimation.value : widget.angle;

        final double radius = widget.size / 2;
        final double trackRadius = radius - widget.trackWidth / 2 - 12;

        final double handleX = radius + trackRadius * math.cos(currentAngle - math.pi / 2);
        final double handleY = radius + trackRadius * math.sin(currentAngle - math.pi / 2);

        final moodState = _getMoodForAngle(currentAngle);

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            widget.onMoodChanged(moodState);
          }
        });

        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: GestureDetector(
            onPanUpdate: (details) => _updateGesture(details.localPosition),
            onPanDown: (details) => _updateGesture(details.localPosition),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: moodState.themeColor.withValues(alpha: 0.25),
                        blurRadius: 40,
                        spreadRadius: 2,
                      ),
                    ],
                    gradient: const SweepGradient(
                      colors: [
                        Color(0xFFF8A170),
                        Color(0xFFF472B6),
                        Color(0xFFC084FC),
                        Color(0xFF818CF8),
                        Color(0xFF4FD1C5),
                        Color(0xFF4ADE80),
                        Color(0xFFFBBF24),
                        Color(0xFFF8A170),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: widget.size - widget.trackWidth * 2 - 24,
                  height: widget.size - widget.trackWidth * 2 - 24,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF050A14),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: moodState.faceColor,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: SizedBox(
                        key: ValueKey(moodState.label),
                        child: moodState.faceWidget,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: handleX - 25,
                  top: handleY - 25,
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFE0F2F1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white24,
                          blurRadius: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CurvePainter extends CustomPainter {
  final bool isUpward;
  final double strokeWidth;

  _CurvePainter({required this.isUpward, this.strokeWidth = 2.5});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1E293B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final path = Path();
    if (isUpward) {
      path.moveTo(0, size.height);
      path.quadraticBezierTo(size.width / 2, 0, size.width, size.height);
    } else {
      path.moveTo(0, 0);
      path.quadraticBezierTo(size.width / 2, size.height, size.width, 0);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SquintEyePainter extends CustomPainter {
  final bool isLeft;

  _SquintEyePainter({required this.isLeft});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2D3748)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    final path = Path();
    if (isLeft) {
      path.moveTo(0, 0);
      path.lineTo(size.width, size.height / 2);
      path.lineTo(0, size.height);
    } else {
      path.moveTo(size.width, 0);
      path.lineTo(0, size.height / 2);
      path.lineTo(size.width, size.height);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LipsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFF79B0)
      ..style = PaintingStyle.fill;

    final path = Path();
    final double w = size.width;
    final double h = size.height;

    path.moveTo(w / 2, h * 0.3);
    path.cubicTo(w * 0.1, 0, 0, h * 0.5, w / 2, h);
    path.cubicTo(w, h * 0.5, w * 0.9, 0, w / 2, h * 0.3);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
