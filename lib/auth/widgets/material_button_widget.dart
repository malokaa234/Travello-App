import 'package:flutter/material.dart';
import 'package:travello2/constants/colors.dart';

class MaterialButtonWidget extends StatelessWidget {
  const MaterialButtonWidget({
    required this.onPressed,
    required this.text,
    super.key,
  });
  final String text;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      color: PrimaryColor,
      height: 50,
      minWidth: double.infinity,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: const TextStyle(
              color: Color(0xFFFFFFFF),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          const ImageIcon(
            AssetImage('assets/icons/Vector.png'),
            color: Color(0xFFFFFFFF),
            size: 16,
          ),
        ],
      ),
    );
  }
}
