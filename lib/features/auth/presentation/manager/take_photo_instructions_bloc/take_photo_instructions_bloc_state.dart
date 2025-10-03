part of 'take_photo_instructions_bloc_bloc.dart';

final class TakePhotoInstructionsBlocState extends Equatable {


  final int currentTakePhotoInstructionsPage;


  const TakePhotoInstructionsBlocState({this.currentTakePhotoInstructionsPage=0});



  TakePhotoInstructionsBlocState copyWith({int? currentTakePhotoInstructionsPage}) 
  {
    return TakePhotoInstructionsBlocState(
      currentTakePhotoInstructionsPage: currentTakePhotoInstructionsPage??this.currentTakePhotoInstructionsPage);
  }


  
  @override
  List<Object> get props => [currentTakePhotoInstructionsPage];
}

