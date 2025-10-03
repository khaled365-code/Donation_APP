import 'package:donationist_app/features/auth/domain/entities/take_id_photo_instructions_entity.dart';
import 'package:donationist_app/features/auth/presentation/views/widgets/take_a_photo/take_photo_instruction_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TakePhotoInstructionsColumn extends StatelessWidget {
  const TakePhotoInstructionsColumn({super.key, required this.takeIdPhotoInstructionsList});

  final List<TakeIdPhotoInstructionsEntity> takeIdPhotoInstructionsList;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: takeIdPhotoInstructionsList.asMap().entries.map((item) {
        int index = item.key;
        var value = item.value;
        return index == 1
            ? Padding(
                padding: EdgeInsets.symmetric(vertical: 14.h),
                child: TakePhotoInstructionRow(
                  takeIdPhotoInstructionsEntity: value,
                ),
              )
            : TakePhotoInstructionRow(takeIdPhotoInstructionsEntity: value);
      }).toList(),
    );
  }
}
