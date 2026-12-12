import 'package:flutter/material.dart';

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.fillColor = const Color(0xFF8B8C9E),
  });

  final IconData icon;
  final VoidCallback onPressed;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: onPressed,
      elevation: 6.0,
      constraints: const BoxConstraints.tightFor(width: 44.0, height: 44.0),
      shape: const CircleBorder(),
      fillColor: fillColor,
      child: Icon(icon, color: Colors.white, size: 26),
    );
  }
}