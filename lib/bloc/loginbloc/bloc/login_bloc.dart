import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cb_ticket/api/api.dart';
import 'package:cb_ticket/api/request.dart';
import 'package:equatable/equatable.dart';
import 'package:cb_ticket/model/dashboardmodel.dart';
import 'package:cb_ticket/model/loginmodel.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  ApiService apiService = ApiService();

  LoginBloc() : super(LoginInitial());

  @override
  Stream<LoginState> mapEventToState(LoginEvent event) async* {
    if (event is LoginButtonPressed) {
      yield* loginblocdetails(employeeCode: event.employeeCode, password:event.password, mobileLogin: event.mobileLogin, imeiNumber: event.imeiNumber, validationOnly: event.validationOnly, sessionID: event.sessionID,deviceid: event.deviceid,fcmtoken: event.fcmtoken);
    }
    else if(event is Dashboardview){
      yield* dashboarddetails(createdby: event.createdby, cmpnyid: event.cmpanyid);
    }
    else if(event is Changepassword){
      yield* changepassdetails(createdby:event.createdby, employeeid: event.employeeid, newpass: event.newpass, renewpass: event.renewpass);
    }

  }
  Stream<LoginState> loginblocdetails({ 
  required String employeeCode,
  required String password,
  required String mobileLogin,
  required String imeiNumber,
  required int validationOnly,
  required String sessionID,
  required String deviceid,
  required String fcmtoken 
    }
  ) async* {
      yield LoginLoading();

        final response = await apiService.validateLogin(
          LoginRequest(
            employeeCode: employeeCode,
            password: password,
            mobileLogin: mobileLogin,
            imeiNumber: imeiNumber,
            validationOnly:validationOnly,
            sessionID: sessionID,
            deviceid: deviceid,
            devicetoken: fcmtoken
          ));
      if(response =="Success"){
        yield LoginSuccess(response);
      } else {
        yield LoginFailure(response);
      }
    }
 
  Stream<LoginState> dashboarddetails({ 
  required int createdby,
  required int cmpnyid,  
    }
  ) async* {
      yield DashLoading();

        final response = await apiService.getmydashboard(cmpnyid, createdby);
        print(response!.dataTable1!.length);
      if(response != null){
        yield DashSuccess(response.dataTable1,response.dataTable2);
      } else {
        yield DashFailure("Data not fetched");
      }
    }
  Stream<LoginState> changepassdetails({ 
  required int createdby,
  required int employeeid,
  required String newpass,
  required String renewpass, 
    }
  ) async* {
      yield ChangepassLoading();

        final response = await apiService.changepass(employeeid:employeeid,createdby: createdby, newpass: newpass,renewpass: renewpass);
        print(response!.data.dataTable1!.length);
      if(response.data.dataTable1![0].alerttype==1){
        yield ChangepassSuccess(response.data.dataTable1![0].message);
      } else {
        yield ChangepassFailure(response.data.dataTable1![0].message);
      }
    }
 
  }

