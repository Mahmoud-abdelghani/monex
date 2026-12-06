import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_formatters.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';

/// Circle showing the month total. The number counts up from zero and the
/// color blends from blue toward the type color as the total approaches
/// [maxAmount]. It replays whenever the month, total or type changes.
class AnimatedTotalCircle extends StatefulWidget {
  static const double maxAmount = 10000;

  final double total;
  final DateTime month;
  final TransactionType type;
  final String caption;
  final String subCaption;

  const AnimatedTotalCircle({
    super.key,
    required this.total,
    required this.month,
    required this.type,
    required this.caption,
    required this.subCaption,
  });

  @override
  State<AnimatedTotalCircle> createState() => _AnimatedTotalCircleState();
}

class _AnimatedTotalCircleState extends State<AnimatedTotalCircle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;

  Color _fromColor = HomePalette.primary;
  late Color _toColor;

  Color _targetColor() {
    final ratio =
        (widget.total / AnimatedTotalCircle.maxAmount).clamp(0.0, 1.0);
    return Color.lerp(
      HomePalette.primary,
      widget.type.circleEndColor,
      ratio.toDouble(),
    )!;
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _progress = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _toColor = _targetColor();
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant AnimatedTotalCircle oldWidget) {
    super.didUpdateWidget(oldWidget);

    final changed = oldWidget.total != widget.total ||
        oldWidget.month != widget.month ||
        oldWidget.type != widget.type;
    if (!changed) return;

    _fromColor = Color.lerp(_fromColor, _toColor, _progress.value)!;
    _toColor = _targetColor();
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = ScreenSize.height * 0.2;
    final hasFraction = widget.total != widget.total.roundToDouble();

    return Column(
      children: [
        AnimatedBuilder(
          animation: _progress,
          builder: (context, _) {
            final color = Color.lerp(_fromColor, _toColor, _progress.value)!;
            final value = widget.total * _progress.value;

            return SizedBox(
              width: size * 1.35,
              height: size * 1.35,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: size * 1.35,
                    height: size * 1.35,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color.withValues(alpha: 0.07),
                    ),
                  ),
                  Container(
                    width: size * 1.17,
                    height: size * 1.17,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color.withValues(alpha: 0.12),
                    ),
                  ),
                  Container(
                    width: size,
                    height: size,
                    padding: EdgeInsets.all(size * 0.12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Color.lerp(color, Colors.white, 0.22)!,
                          color,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: color.withValues(alpha: 0.35),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              TransactionFormatters.animatedAmount(
                                value,
                                hasFraction: hasFraction,
                              ),
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: ScreenSize.height * 0.04,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              AmountFormatter.currency,
                              style: TextStyle(
                                fontSize: ScreenSize.height * 0.0165,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withValues(alpha: 0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        SizedBox(height: ScreenSize.height * 0.014),
        Text(
          widget.caption,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: ScreenSize.height * 0.0178,
            fontWeight: FontWeight.w700,
            color: HomePalette.textDark,
          ),
        ),
        SizedBox(height: ScreenSize.height * 0.003),
        Text(
          widget.subCaption,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: ScreenSize.height * 0.0145,
            color: HomePalette.textGrey,
          ),
        ),
      ],
    );
  }
}
