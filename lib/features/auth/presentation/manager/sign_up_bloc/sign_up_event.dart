part of 'sign_up_bloc.dart';

@immutable
sealed class SignUpEvent {}



final class IncreaseCurrentSignupProcessPage extends SignUpEvent {}
final class DecreaseCurrentSignupProcessPage extends SignUpEvent {}
