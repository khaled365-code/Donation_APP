


import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';

class TermsAndConditionsAgree extends StatelessWidget {
  const TermsAndConditionsAgree({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RichText(
            text: TextSpan(
                children: [
                  TextSpan(text: 'By logging, you agree to our ',style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.c9E9E9E
                  )),
                  TextSpan(text: 'Terms & Conditions',style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.c242424
                  )),
                ]
            )),
      ],
    );
  }
}
