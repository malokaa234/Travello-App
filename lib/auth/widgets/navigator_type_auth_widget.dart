import 'package:flutter/material.dart';
import 'package:travello2/constants/colors.dart';

class NavigatorTypeAuthWidget extends StatelessWidget {
  const NavigatorTypeAuthWidget({
    required this.text,
    required this.subtext,
    required this.onPressed,
    super.key,
  });
  final String text;
  final String subtext;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: TextStyle(
            color: TextColor,
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
        TextButton(
          onPressed: onPressed,
          child: Text(
            subtext,
            style: TextStyle(
              color: PrimaryColor,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
