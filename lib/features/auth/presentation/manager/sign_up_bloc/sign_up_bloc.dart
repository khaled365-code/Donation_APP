import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignupBloc extends Bloc<SignUpEvent, SignupState> {


  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController=TextEditingController();
  TextEditingController confirmPassController=TextEditingController();
  GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();

  SignupBloc() : super(SignupState()) {
    on<SignUpEvent>((event, emit) {

    if(event is IncreaseCurrentSignupProcessPage)
      {
        if(state.currentSignUpProcessPage! < 2)
          {
            emit(state.copyWith(currentSignUpProcessPage: state.currentSignUpProcessPage!+1));
          }
      }

    if(event is DecreaseCurrentSignupProcessPage)
    {
      if(state.currentSignUpProcessPage! > 0)
        {
          emit(state.copyWith(currentSignUpProcessPage: state.currentSignUpProcessPage!-1));
        }
    }





    });
  }
}
