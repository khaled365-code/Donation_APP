




import 'package:flutter/material.dart';

import '../../../../../core/widgets/space_widget.dart';
import '../widgets/logo_with_donationist_text.dart';
import '../widgets/page_view_body.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
            children:
            [
              LogoWithDonationistText(),
              SpaceWidget(height: 13,),
              PageViewBody(),

            ],
          ),),
    );
  }
}
