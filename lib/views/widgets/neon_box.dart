import 'package:flutter/material.dart';

class NeonBox extends StatelessWidget {
  final Widget child;
  final Color glowColor;
  final EdgeInsets padding;
  final double borderRadius;
  final bool animatePulse;

  const NeonBox({
    super.key,
    required this.child,
    this.glowColor = const Color(0xFF00EDFF),
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    this.borderRadius = 30.0,
    this.animatePulse = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: glowColor.withValues(alpha: 0.8),
          width: 2.5,
        ),
        boxShadow: [
          BoxShadow(
            color: glowColor.withValues(alpha: 0.4),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 0),
          ),
          BoxShadow(
            color: glowColor.withValues(alpha: 0.2),
            blurRadius: 30,
            spreadRadius: 5,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: child,
    );
  }
}
