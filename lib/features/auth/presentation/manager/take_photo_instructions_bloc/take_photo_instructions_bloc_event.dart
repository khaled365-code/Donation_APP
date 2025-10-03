part of 'take_photo_instructions_bloc_bloc.dart';

sealed class TakePhotoInstructionsBlocEvent extends Equatable {
  const TakePhotoInstructionsBlocEvent();

  @override
  List<Object> get props => [];
}



final class IncreaseTakePhotoInstructionsPageEvent extends TakePhotoInstructionsBlocEvent
{


}

final class DecreaseTakePhotoInstructionsPageEvent extends TakePhotoInstructionsBlocEvent{}