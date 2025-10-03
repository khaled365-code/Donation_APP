import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

class DonationAppBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    log('${bloc.runtimeType} is chamged to $change');
  }

  @override
  void onClose(BlocBase bloc) {
    log('${bloc.runtimeType} is closed');
  }

  @override
  void onCreate(BlocBase bloc) {
    log('${bloc.runtimeType} is created');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    log('${bloc.runtimeType} has error and the error is $error');
  }
}
