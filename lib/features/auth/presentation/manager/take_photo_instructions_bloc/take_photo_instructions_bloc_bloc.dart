import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'take_photo_instructions_bloc_event.dart';
part 'take_photo_instructions_bloc_state.dart';

class TakePhotoInstructionsBloc
    extends
        Bloc<TakePhotoInstructionsBlocEvent, TakePhotoInstructionsBlocState> {
  TakePhotoInstructionsBloc() : super(TakePhotoInstructionsBlocState()) {
    on<TakePhotoInstructionsBlocEvent>((event, emit) {
      if (event is IncreaseTakePhotoInstructionsPageEvent) {
        if (state.currentTakePhotoInstructionsPage < 3) {
          emit(
            state.copyWith(
              currentTakePhotoInstructionsPage:
                  state.currentTakePhotoInstructionsPage + 1,
            ),
          );
        }
      }

      if (event is DecreaseTakePhotoInstructionsPageEvent) {
        if (state.currentTakePhotoInstructionsPage > 0) {
          emit(
            state.copyWith(
              currentTakePhotoInstructionsPage:
                  state.currentTakePhotoInstructionsPage - 1,
            ),
          );
        }
      }
    });
  }
}
