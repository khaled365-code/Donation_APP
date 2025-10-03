

import 'package:flutter/material.dart';
import '../../../../../../core/widgets/custom_outlined_text_field_widget.dart';

class LoginEmailAddressField extends StatelessWidget {
  const LoginEmailAddressField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedTextField(
      contentPadding: EdgeInsetsDirectional.symmetric(vertical: 12,horizontal: 22),
      controller: TextEditingController(),
      keyBoardType: TextInputType.emailAddress,
      hintText: 'Email Address OR phone number',
    );
  }
}