part of 'sign_up_bloc.dart';

@immutable
sealed class SignUpEvent extends Equatable {}



final class IncreaseCurrentSignupProcessPage extends SignUpEvent {

  @override
  List<Object?> get props => throw UnimplementedError();
}
final class DecreaseCurrentSignupProcessPage extends SignUpEvent {

  @override
  List<Object?> get props => throw UnimplementedError();
}
