
import 'package:final_project/features/auth/presentation/view/widgets/screen_color_codes.dart';
import 'package:flutter/material.dart';


class CustomPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const CustomPrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,

      child: FilledButton(
        onPressed: onPressed,

        style: FilledButton.styleFrom(
          backgroundColor: ScreenColorCodes.forestGreen,
          foregroundColor: Colors.white,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),

        child: Text(text),
      ),
    );
  }
}
