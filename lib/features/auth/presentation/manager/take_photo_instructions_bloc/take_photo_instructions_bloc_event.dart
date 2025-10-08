part of 'take_photo_instructions_bloc_bloc.dart';

sealed class TakePhotoInstructionsBlocEvent extends Equatable {}



final class IncreaseTakePhotoInstructionsPageEvent extends TakePhotoInstructionsBlocEvent
{
  @override
  List<Object> get props => [];

}

final class DecreaseTakePhotoInstructionsPageEvent extends TakePhotoInstructionsBlocEvent{

  @override
  List<Object> get props => [];
}