part of 'login_bloc.dart';


abstract class LoginEvent extends Equatable {
   const LoginEvent();

  @override
  List<Object> get props => [];
}

class LoginButtonPressed extends LoginEvent {
    final String employeeCode;
    final String password;
    final String mobileLogin;
    final String imeiNumber;
    final int validationOnly;
    final String sessionID;
    final String deviceid;
    final String fcmtoken;

  const LoginButtonPressed({
  required this.employeeCode,
  required this.password,
  required this.mobileLogin,
  required this.imeiNumber,
  required this.validationOnly,
  required this.sessionID,
  required this.deviceid,
  required this.fcmtoken
  });
}
class Dashboardview extends LoginEvent {
    
   final  int createdby;
   final  int cmpanyid;

  const Dashboardview({
  required this.createdby,
  required this.cmpanyid
  });
}

class Changepassword extends LoginEvent {
    
   final  int createdby;
   final  int employeeid;
   final String newpass;
   final String renewpass; 

  const Changepassword({
  required this.createdby,
  required this.employeeid,
  required this.newpass,
  required this.renewpass,
  });
}