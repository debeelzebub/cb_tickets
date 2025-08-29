import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cb_ticket/api/db.dart';
import 'package:cb_ticket/api/request.dart';
import 'package:cb_ticket/api/responds.dart';
import 'package:cb_ticket/authentication/authenticationuser.dart';
import 'package:cb_ticket/model/changepasswrd.dart';
import 'package:cb_ticket/model/dashboardmodel.dart';
import 'package:cb_ticket/model/loginmodel.dart';
import 'package:cb_ticket/model/mytickets.dart';
import 'package:cb_ticket/model/raisefileupload.dart';
import 'package:cb_ticket/model/raiseticketmodel.dart';
import 'package:cb_ticket/model/ticketstatus.dart';
import 'package:cb_ticket/model/ticketview.dart';
import 'package:cb_ticket/url.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';

class ApiService {
  Dio client = Dio();
  SharedPreferences? pref;

  raiseticketurl raisedata = raiseticketurl();
  // Future<LoginResponse> validateLogin(LoginRequest request) async {
  //   final response = await http.post(
  //     Uri.parse(raisedata.validateLogin),
  //     headers: <String, String>{
  //       'Content-Type': 'application/json; charset=UTF-8',
  //     },
  //     body: jsonEncode(request.toJson()),
  //   );

  //   if (response.statusCode == 200) {
  //     return LoginResponse.fromJson(jsonDecode(response.body));
  //     print(object)
  //   } else {
  //     throw Exception('Failed to login');
  //   }
  // }

    Future<String> validateLogin(LoginRequest request) async {
        ResponseData? userlist;
   print("reached database login ${request.employeeCode} ${request.password} ${request.imeiNumber} ${request.mobileLogin} ${request.sessionID} ${request.validationOnly}");
   try{
    final response = await client.post(
      raisedata.validateLogin,
      data: request,
      options: Options( 
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    print("create a grp ${response.data}");
    if(response.statusCode==200){
      if(response.data["data"]["status"]==null){
     pref = await SharedPreferences.getInstance();
      userlist = ResponseData.fromJson(response.data);
       pref!.setInt("userlevel", userlist.loginDetails[0].userLevel)??1;
       pref!.setInt("status", userlist.loginDetails[0].userBranchStatus =="Open"?1:0)??0;
      // await _saveToSharedPreferences(userlist);
        await SQlHelper.adddata(empname: userlist.loginDetails[0].employeeName??"",empcode:"${userlist.loginDetails[0].employeeCode}",empid:userlist.loginDetails[0].idEmployee , designation: userlist.loginDetails[0].department??"",photo:userlist.loginDetails[0].employeephoto==null||userlist.loginDetails[0].employeephoto==""?"":userlist.loginDetails[0].employeephoto??"", bid: userlist.loginDetails[0].idBranch,cid: userlist.loginDetails[0].idCompany, bname: '${userlist.loginDetails[0].branchName}',  );
        return "Success";
      }else{
      return "failed";
    }  
    }
    else{
      return "failed";
    }
   }catch (e){
    print("Login error: $e");
     return "failed";
   }
  }
    Future<TicketResponse?> getmyticket(int? companyid,int? createdby,int? actionid) async {
      TicketResponse? myticket;
   
    final response = await client.post(
      raisedata.raiseticker,
      data: {
        "idCompany":companyid,
        "Action":actionid,
        "CreatedBy":createdby,
        "TicketRaisedDate":"0001-01-01T00:00:00",
        "TargetDateTime":"2024-07-16T21:08:28.7880301+05:30"
      },
      options: Options( 
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    print("My ticket ${response.data}");
    if(response.statusCode==200){
      // if(response.data["data"]["status"]==null){
      myticket = TicketResponse.fromJson(response.data["data"]);
        return myticket;
    //   }else{
    //   return myticket;
    // }  
    }
    else{
      return myticket;
    }
  }
    Future<TicketResponse?> getmyticketdept(int? companyid,int? createdby,int? actionid,int? dept) async {
      TicketResponse? myticket;
   
    final response = await client.post(
      raisedata.raiseticker,
      data: {
        "idCompany":companyid,
        "Action":actionid,
        "CreatedBy":createdby,
        "idDepartment":dept,  
        "TargetDateTime":"2024-08-15T17:10:53.658978+05:30"
      },
      options: Options( 
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    print("My ticket ${response.data}");
    if(response.statusCode==200){
      if(response.data["data"]["status"]==null){
      myticket = TicketResponse.fromJson(response.data["data"]);
        return myticket;
      }else{
      return myticket;
    }  
    }
    else{
      return myticket;
    }
  }
    Future<Data?> getmydashboard(int? companyid,int? createdby) async {
      Data? myticket;
   pref = await SharedPreferences.getInstance();
   int userlevel = pref!.getInt("userlevel")??1;
    final response = await client.post(
      raisedata.dashboard,
      data: {
      "Action":1,
      "idCompany":companyid,
      "CreatedBy":createdby,
      "UserLevel":userlevel},
      options: Options( 
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    print("My ticket ${response.data["data"]}");
    if(response.statusCode==200){
       print("My ticket ${response.data["data"]["status"]}");
      if(response.data["data"]["status"]==null){
         print("My ticket ${response.data["data"]}");
      myticket = Data.fromJson(response.data["data"]);
        return myticket;
      }else{
      return myticket;
    }  
    }
    else{
      return myticket;
    }
  }
  Future<TicketData?> getviewmyticket(int? companyid,int? createdby,String? idticketencrypted) async {
        TicketData? myticket;
   
    final response = await client.post(
      raisedata.raiseticker,
      data: {
        "idCompany":companyid,
        "Action":3,
        "CreatedBy":createdby,
        "idTicketEncrypted":idticketencrypted,
        "TicketRaisedDate":"0001-01-01T00:00:00",
        "TargetDateTime":"2024-07-16T21:08:28.7880301+05:30"
      },
      options: Options( 
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    print("My ticket ${response.data}");
    if(response.statusCode==200){
      if(response.data["data"]["status"]==null){
      myticket = TicketData.fromJson(response.data["data"]);
        return myticket;
      }else{
      return myticket;
    }  
    }
    else{
      return myticket;
    }
  }
  Future<PasswordResponse?> changepass(
    {required int createdby,
  required int employeeid,
  required String newpass,
  required String renewpass,
  } ) async {
        PasswordResponse? myticket;
   
    final response = await client.post(
      raisedata.changepass,
      data: {
        "Action":7,
        "idEmployee":employeeid,
        "CreatedBy":createdby,
        "NewPassword":newpass,
        "ReEnterPassword":renewpass
      },
      options: Options( 
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    print("My ticket ${response.data}");
    if(response.statusCode==200){
      if(response.data["data"]["status"]==null){
      myticket = PasswordResponse.fromJson(response.data);
        return myticket;
      }else{
      return myticket;
    }  
    }
    else{
      return myticket;
    }
  }

  Future<DataModel> getmaster(MasterRequest request) async {
   DataModel? masterlist;
   
    final response = await client.post(
      raisedata.getMaster,
      data: request,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    print("respondsssss ${response.data}");
   if (response.statusCode == 200) {
    // jsonResponse = json.decode(response.body); 
      masterlist = DataModel.fromJson(response.data);
      print("${masterlist.companyMaster}");
     
    } else {
      throw Exception('Failed to load data');
    }
    
    // (response.data as List).forEach((element) {
    //   masterlist.add(DataModel.fromJson(element));
    // });
    return masterlist;
  //   DoubleResponse(
  //       response.data['status'] == 'success', response.data['chatid']);
  }
  Future<MasterDataResponse> getstatusmaster(int empid,int idcmpny,int Ticketid) async {
   MasterDataResponse? masterlist;
   
    final response = await client.post(
      raisedata.getMasterstatus,
      data: {
        "table": "dbo.[ufn_GetStatusMaster]($empid,$idcmpny,$Ticketid)",
        "columns": "idStatus ,Status",
        "where": "1 = 1",
        "createdBy": "$empid",
        "orderBy": "idStatus ASC",
        "idCompany": idcmpny
      },
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    print("respondssssstatus ${response.data}");
   if (response.statusCode == 200) {
    // jsonResponse = json.decode(response.body); 
      masterlist = MasterDataResponse.fromJson(response.data["data"]);
      print("masterrr ${masterlist.getMasterData!.length}");
     
    } else {
      throw Exception('Failed to load data');
    }
    
    // (response.data as List).forEach((element) {
    //   masterlist.add(DataModel.fromJson(element));
    // });
    return masterlist;
  //   DoubleResponse(
  //       response.data['status'] == 'success', response.data['chatid']);
  }


//   Future<void> _saveToSharedPreferences(ResponseData userlist) async {
//   final prefs = await SharedPreferences.getInstance();
//   final userJson = jsonEncode(userlist.toJson());
//   await prefs.setString('user_data', userJson);
// }
// Future<ResponseData?> getUserData() async {
//   final prefs = await SharedPreferences.getInstance();
//   final userJson = prefs.getString('user_data');
//   if (userJson != null) {
//     final Map<String, dynamic> userMap = jsonDecode(userJson);
//     return ResponseData.fromJson(userMap);
//   }
//   return null;
// }
}
