


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/widgets/space_widget.dart';
import '../../../../domain/entities/take_id_photo_instructions_entity.dart';

class TakePhotoInstructionRow extends StatelessWidget {
  const TakePhotoInstructionRow({super.key,required this.takeIdPhotoInstructionsEntity});

  final TakeIdPhotoInstructionsEntity takeIdPhotoInstructionsEntity;
  @override
  Widget build(BuildContext context) {
    return Row(
      children:
      [
        SvgPicture.asset(takeIdPhotoInstructionsEntity.instructionIcon),
        SpaceWidget(width: 22,),
        Text(takeIdPhotoInstructionsEntity.instructionText,style: TextStyle(
          color: Colors.black,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),),
      ],
    );
  }
}
