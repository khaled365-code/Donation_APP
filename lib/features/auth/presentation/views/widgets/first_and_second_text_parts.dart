


import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';

class FirstAndSecondTextParts extends StatelessWidget {
  const FirstAndSecondTextParts({super.key, required this.firstText, required this.secText, required this.onSecTextPressed});

  final String firstText,secText;
  final VoidCallback onSecTextPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RichText(
            text: TextSpan(
             children:
             [
               TextSpan(text: firstText ,style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.c242424
               )),
               TextSpan(text: ' '),
               TextSpan(text: secText ,style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.primaryColor
               ),recognizer: TapGestureRecognizer()..onTap=onSecTextPressed)
             ]
            )),
      ],
    );
  }
}
