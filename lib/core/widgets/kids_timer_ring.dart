import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/kids_theme.dart';

/// An animated circular timer with gradient sweep
class KidsTimerRing extends StatefulWidget {
  final double progress; // 0.0 to 1.0
  final double size;
  final double strokeWidth;
  final Color? backgroundColor;
  final Gradient? progressGradient;
  final Widget? child;
  final bool showPulse;
  final bool enableHaptics;
  final VoidCallback? onTimeLow;

  const KidsTimerRing({
    super.key,
    required this.progress,
    this.size = 80,
    this.strokeWidth = 6,
    this.backgroundColor,
    this.progressGradient,
    this.child,
    this.showPulse = false,
    this.enableHaptics = true,
    this.onTimeLow,
  });

  @override
  State<KidsTimerRing> createState() => _KidsTimerRingState();
}

class _KidsTimerRingState extends State<KidsTimerRing>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _sweepController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _sweepAnimation;
  
  bool _hasTriggeredLowTime = false;

  @override
  void initState() {
    super.initState();
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _sweepController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    
    _sweepAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _sweepController,
      curve: Curves.easeInOut,
    ));
    
    _sweepController.repeat();
  }

  @override
  void didUpdateWidget(KidsTimerRing oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    // Check for low time warning
    if (widget.progress <= 0.2 && !_hasTriggeredLowTime) {
      _hasTriggeredLowTime = true;
      if (widget.enableHaptics) {
        HapticFeedback.lightImpact();
      }
      widget.onTimeLow?.call();
    } else if (widget.progress > 0.2) {
      _hasTriggeredLowTime = false;
    }
    
    // Control pulse animation
    if (widget.showPulse && widget.progress <= 0.2) {
      _pulseController.repeat(reverse: true);
    } else {
      _pulseController.stop();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _sweepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.backgroundColor ?? 
        Theme.of(context).colorScheme.surfaceContainerHighest;
    final progressGradient = widget.progressGradient ?? KidsTheme.indigoToSky;
    
    return AnimatedBuilder(
      animation: Listenable.merge([_pulseAnimation, _sweepAnimation]),
      builder: (context, child) {
        return Transform.scale(
          scale: widget.showPulse && widget.progress <= 0.2 
              ? _pulseAnimation.value 
              : 1.0,
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Stack(
              children: [
                // Background circle
                CustomPaint(
                  size: Size(widget.size, widget.size),
                  painter: _TimerRingPainter(
                    progress: 1.0,
                    strokeWidth: widget.strokeWidth,
                    backgroundColor: backgroundColor,
                  ),
                ),
                // Progress circle with gradient
                CustomPaint(
                  size: Size(widget.size, widget.size),
                  painter: _TimerRingPainter(
                    progress: widget.progress,
                    strokeWidth: widget.strokeWidth,
                    progressGradient: progressGradient,
                    sweepAnimation: _sweepAnimation.value,
                  ),
                ),
                // Center content
                if (widget.child != null)
                  Center(child: widget.child!),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TimerRingPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color? backgroundColor;
  final Gradient? progressGradient;
  final double sweepAnimation;

  _TimerRingPainter({
    required this.progress,
    required this.strokeWidth,
    this.backgroundColor,
    this.progressGradient,
    this.sweepAnimation = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    
    // Background circle
    if (backgroundColor != null) {
      final backgroundPaint = Paint()
        ..color = backgroundColor!
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      
      canvas.drawCircle(center, radius, backgroundPaint);
    }
    
    // Progress circle
    if (progressGradient != null && progress > 0) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      final progressPaint = Paint()
        ..shader = progressGradient!.createShader(rect)
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      
      // Add sweep effect
      if (sweepAnimation > 0) {
        progressPaint.maskFilter = MaskFilter.blur(
          BlurStyle.normal,
          sweepAnimation * 2,
        );
      }
      
      final sweepAngle = 2 * 3.14159 * progress;
      canvas.drawArc(
        rect,
        -3.14159 / 2, // Start from top
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is _TimerRingPainter &&
        (oldDelegate.progress != progress ||
         oldDelegate.sweepAnimation != sweepAnimation);
  }
}

/// A specialized timer ring for quiz questions
class KidsQuizTimer extends StatelessWidget {
  final int timeRemaining; // in seconds
  final int totalTime; // in seconds
  final VoidCallback? onTimeUp;
  final bool showTimeText;

  const KidsQuizTimer({
    super.key,
    required this.timeRemaining,
    required this.totalTime,
    this.onTimeUp,
    this.showTimeText = true,
  });

  @override
  Widget build(BuildContext context) {
    final progress = timeRemaining / totalTime;
    final isLowTime = progress <= 0.2;
    
    return KidsTimerRing(
      progress: progress,
      size: 100,
      strokeWidth: 8,
      showPulse: isLowTime,
      enableHaptics: true,
      onTimeLow: isLowTime ? onTimeUp : null,
      progressGradient: isLowTime 
          ? const LinearGradient(
              colors: [KidsTheme.danger, Color(0xFFFF6F61)],
            )
          : KidsTheme.indigoToSky,
      child: showTimeText
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.timer_rounded,
                  size: 24,
                  color: isLowTime 
                      ? KidsTheme.danger 
                      : KidsTheme.primary,
                ),
                const SizedBox(height: 4),
                Text(
                  '${timeRemaining}s',
                  style: KidsTextStyles.titleMedium.copyWith(
                    color: isLowTime 
                        ? KidsTheme.danger 
                        : KidsTheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            )
          : Icon(
              Icons.timer_rounded,
              size: 32,
              color: isLowTime 
                  ? KidsTheme.danger 
                  : KidsTheme.primary,
            ),
    );
  }
}
