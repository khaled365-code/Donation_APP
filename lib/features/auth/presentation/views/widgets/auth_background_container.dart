


import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';

class AuthBackgroundContainer extends StatelessWidget {
  const AuthBackgroundContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      color: AppColors.primaryColor,
      width: MediaQuery.sizeOf(context).width,
      height: MediaQuery.sizeOf(context).height,
    );
  }
}
