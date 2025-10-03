part of 'sign_up_bloc.dart';

final class SignupState extends Equatable {

  final int? currentSignUpProcessPage;


  const SignupState({this.currentSignUpProcessPage=0});



  SignupState copyWith({int? currentSignUpProcessPage})
  {
    return SignupState(currentSignUpProcessPage: currentSignUpProcessPage??this.currentSignUpProcessPage);

  }


  @override
  List<Object?> get props => [currentSignUpProcessPage];



}

