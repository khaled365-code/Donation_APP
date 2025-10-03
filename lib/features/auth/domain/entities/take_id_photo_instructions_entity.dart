


import 'package:equatable/equatable.dart';

class TakeIdPhotoInstructionsEntity extends Equatable
{

  final String instructionIcon,instructionText;

  const TakeIdPhotoInstructionsEntity({required this.instructionIcon,required this.instructionText});


  @override
  List<Object?> get props => [instructionIcon,instructionText];


}