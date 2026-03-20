import 'package:flutter/material.dart';

class _EggParticle {
  final double xOffset;
  final double yTravel;
  final double size;
  final double rotate;
  final double start;
  final double end;

  const _EggParticle({
    required this.xOffset,
    required this.yTravel,
    required this.size,
    required this.rotate,
    required this.start,
    required this.end,
  });
}

class EggRiseFeedback {
  static void show(BuildContext context, {required int quantity}) {
    final overlayState = Overlay.maybeOf(context);
    if (overlayState == null) return;

    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _EggRiseFeedbackContent(
        quantity: quantity,
        onCompleted: () {
          entry.remove();
        },
      ),
    );

    overlayState.insert(entry);
  }
}

class _EggRiseFeedbackContent extends StatefulWidget {
  final int quantity;
  final VoidCallback onCompleted;

  const _EggRiseFeedbackContent({
    required this.quantity,
    required this.onCompleted,
  });

  @override
  State<_EggRiseFeedbackContent> createState() => _EggRiseFeedbackContentState();
}

class _EggRiseFeedbackContentState extends State<_EggRiseFeedbackContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_EggParticle> _particles;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    );

    final comboCount = _comboCount(widget.quantity);
    _particles = List.generate(comboCount, (index) {
      final spread = (index - (comboCount - 1) / 2) * 16;
      final start = (index * 0.06).clamp(0.0, 0.7);
      final end = (start + 0.55).clamp(0.35, 1.0);
      return _EggParticle(
        xOffset: spread.toDouble(),
        yTravel: 90 + (index * 8),
        size: 28 + (index % 2 == 0 ? 2 : 0),
        rotate: (index.isEven ? -1 : 1) * 0.18,
        start: start,
        end: end,
      );
    });

    _controller.forward();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onCompleted();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _comboCount(int quantity) {
    if (quantity <= 5) return 1;
    if (quantity <= 10) return 2;
    if (quantity <= 20) return 3;
    if (quantity <= 30) return 4;
    if (quantity <= 50) return 5;
    return 6;
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox.expand(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              return Stack(
                children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: _particles.map((particle) {
                        final t = CurvedAnimation(
                          parent: _controller,
                          curve: Interval(
                            particle.start,
                            particle.end,
                            curve: Curves.easeOutCubic,
                          ),
                        ).value;

                        final opacity =
                            TweenSequence<double>([
                              TweenSequenceItem(
                                tween: Tween(begin: 0, end: 1),
                                weight: 25,
                              ),
                              TweenSequenceItem(
                                tween: Tween(begin: 1, end: 0),
                                weight: 75,
                              ),
                            ]).transform(t);

                        final scale = Tween<double>(begin: 0.8, end: 1.2)
                            .transform(t.clamp(0.0, 1.0));

                        return Transform.translate(
                          offset: Offset(
                            particle.xOffset,
                            -(particle.yTravel * t),
                          ),
                          child: Opacity(
                            opacity: opacity,
                            child: Transform.rotate(
                              angle: particle.rotate * t,
                              child: Transform.scale(
                                scale: scale,
                                child: Icon(
                                  Icons.egg_rounded,
                                  color: const Color(0xFFE65100),
                                  size: particle.size,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
