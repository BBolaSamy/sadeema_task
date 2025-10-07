import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme/kids_theme.dart';

/// A confetti particle system for celebrations
class KidsConfetti extends StatefulWidget {
  final Widget child;
  final bool isActive;
  final Color? color;
  final int particleCount;
  final Duration duration;
  final double gravity;
  final double speed;

  const KidsConfetti({
    super.key,
    required this.child,
    this.isActive = false,
    this.color,
    this.particleCount = 50,
    this.duration = const Duration(milliseconds: 2000),
    this.gravity = 0.5,
    this.speed = 2.0,
  });

  @override
  State<KidsConfetti> createState() => _KidsConfettiState();
}

class _KidsConfettiState extends State<KidsConfetti>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  List<ConfettiParticle> _particles = [];
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _particles.clear();
        });
      }
    });
  }

  @override
  void didUpdateWidget(KidsConfetti oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (widget.isActive && !oldWidget.isActive) {
      _startConfetti();
    }
  }

  void _startConfetti() {
    _particles.clear();
    
    for (int i = 0; i < widget.particleCount; i++) {
      _particles.add(ConfettiParticle(
        x: _random.nextDouble(),
        y: -0.1,
        vx: (_random.nextDouble() - 0.5) * widget.speed,
        vy: _random.nextDouble() * widget.speed,
        color: widget.color ?? _getRandomColor(),
        size: _random.nextDouble() * 8 + 4,
        rotation: _random.nextDouble() * 2 * math.pi,
        rotationSpeed: (_random.nextDouble() - 0.5) * 0.2,
      ));
    }
    
    _controller.forward(from: 0);
  }

  Color _getRandomColor() {
    final colors = [
      KidsTheme.primary,
      KidsTheme.secondary,
      KidsTheme.tertiary,
      KidsTheme.success,
      KidsTheme.danger,
    ];
    return colors[_random.nextInt(colors.length)];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Check if animations are disabled
    final disableAnimations = MediaQuery.of(context).disableAnimations;
    
    if (disableAnimations || !widget.isActive || _particles.isEmpty) {
      return widget.child;
    }

    return Stack(
      children: [
        widget.child,
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: ConfettiPainter(
                particles: _particles,
                progress: _controller.value,
                gravity: widget.gravity,
              ),
              size: Size.infinite,
            );
          },
        ),
      ],
    );
  }
}

class ConfettiParticle {
  double x;
  double y;
  double vx;
  double vy;
  Color color;
  double size;
  double rotation;
  double rotationSpeed;

  ConfettiParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.color,
    required this.size,
    required this.rotation,
    required this.rotationSpeed,
  });
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;
  final double progress;
  final double gravity;

  ConfettiPainter({
    required this.particles,
    required this.progress,
    required this.gravity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in particles) {
      // Update particle position
      particle.x += particle.vx * 0.016; // Assuming 60fps
      particle.y += particle.vy * 0.016;
      particle.vy += gravity * 0.016;
      particle.rotation += particle.rotationSpeed;

      // Draw particle
      final paint = Paint()
        ..color = particle.color.withOpacity(1 - progress)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(
        particle.x * size.width,
        particle.y * size.height,
      );
      canvas.rotate(particle.rotation);
      
      // Draw confetti shape (small rectangle)
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset.zero,
            width: particle.size,
            height: particle.size * 0.6,
          ),
          const Radius.circular(2),
        ),
        paint,
      );
      
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

/// A simple confetti burst overlay
class KidsConfettiBurst extends StatefulWidget {
  final Widget child;
  final bool trigger;
  final VoidCallback? onComplete;

  const KidsConfettiBurst({
    super.key,
    required this.child,
    this.trigger = false,
    this.onComplete,
  });

  @override
  State<KidsConfettiBurst> createState() => _KidsConfettiBurstState();
}

class _KidsConfettiBurstState extends State<KidsConfettiBurst> {
  bool _isActive = false;

  @override
  void didUpdateWidget(KidsConfettiBurst oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (widget.trigger && !oldWidget.trigger) {
      setState(() {
        _isActive = true;
      });
      
      // Auto-hide after animation
      Future.delayed(const Duration(milliseconds: 2000), () {
        if (mounted) {
          setState(() {
            _isActive = false;
          });
          widget.onComplete?.call();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return KidsConfetti(
      isActive: _isActive,
      particleCount: 30,
      duration: const Duration(milliseconds: 1500),
      child: widget.child,
    );
  }
}

