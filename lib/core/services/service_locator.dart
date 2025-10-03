import 'package:donationist_app/features/auth/presentation/manager/take_photo_instructions_bloc/take_photo_instructions_bloc_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/presentation/manager/sign_up_bloc/sign_up_bloc.dart';

GetIt locator = GetIt.instance;

setupServiceLocator() {
  locator.registerLazySingleton<SignupBloc>(() => SignupBloc());
  locator.registerLazySingleton<TakePhotoInstructionsBloc>(
    () => TakePhotoInstructionsBloc(),
  );
}
