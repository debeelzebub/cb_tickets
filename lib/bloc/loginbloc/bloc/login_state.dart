
part of 'login_bloc.dart';
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String? message;

  const LoginSuccess(this.message);

}

class LoginFailure extends LoginState {
  final String error;

  const LoginFailure(this.error);

}

class DashLoading extends LoginState {}

class DashSuccess extends LoginState {
   List<DashDataTable1>? dashdata;
   List<DashDataTable2>? dashdata2;

  DashSuccess(this.dashdata,this.dashdata2);

}

class DashFailure extends LoginState {
  final String error;

  const DashFailure(this.error);

}

class ChangepassLoading extends LoginState {}

class ChangepassSuccess extends LoginState {
  String? dashdata;

  ChangepassSuccess(this.dashdata);

}

class ChangepassFailure extends LoginState {
  final String error;

  const ChangepassFailure(this.error);

}