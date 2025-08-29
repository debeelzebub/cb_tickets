import 'package:flutter/material.dart';
import 'package:cb_ticket/api/db.dart';
import 'package:cb_ticket/bloc/loginbloc/bloc/login_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class PasswordResetPage extends StatefulWidget {
  @override
  _PasswordResetPageState createState() => _PasswordResetPageState();
}

class _PasswordResetPageState extends State<PasswordResetPage> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool currentvisble = false;
  bool newvisble = false;
  List<Map<String, dynamic>> info = [];
  bool confirmvisble = false;
  SharedPreferences? pref;
  int? userlevel = 0;
  bool? isSubmit=false;
  @override
  void initState() {
    _fetchDataFromDB();
    super.initState();
  }

  void _fetchDataFromDB() async {
    final data = await SQlHelper.readData(id: 1);
    info = data;
    print("....${info[0]["empname"]}");
    pref = await SharedPreferences.getInstance();
    userlevel = pref!.getInt("userlevel") ?? 1;
    int empid = info[0]["empid"];
    int cid = info[0]["cid"];
    setState(() {});
  }

  void _resetPassword() {
    if (_formKey.currentState?.validate() ?? false) {
      int empid = info[0]["empid"];
      int cid = info[0]["cid"];
      // Implement password reset logic here
      context.read<LoginBloc>().add(Changepassword(
          createdby: empid,
          employeeid: empid,
          newpass: _newPasswordController.text,
          renewpass: _confirmPasswordController.text));
          isSubmit=true;
          setState(() {
            
          });
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if(state is ChangepassLoading){

        }else if(state is ChangepassSuccess){
          isSubmit=true;
          setState(() {
            
          });
          ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.dashdata!),
        ),
      );
        }else if(state is ChangepassFailure){
          isSubmit=true;
          setState(() {
            
          });
          ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.error),
        ),
      );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Reset Password'),
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          child: Container(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // Text(
                    //   'Current Password',
                    //   style: TextStyle(fontSize: 16),
                    // ),
                    // SizedBox(height: 10),
                    // TextFormField(
                    //   controller: _currentPasswordController,
                    //   obscureText: !currentvisble,
                    //   obscuringCharacter: "*",
                    //   decoration: InputDecoration(
                    //       labelText: 'Enter Current Password',
                    //       border: OutlineInputBorder(),
                    //       suffixIcon: IconButton(
                    //           onPressed: () {
                    //             if (currentvisble == false) {
                    //               currentvisble = true;
                    //             } else {
                    //               currentvisble = false;
                    //             }
                    //             setState(() {});
                    //           },
                    //           icon: Icon(
                    //             currentvisble == false
                    //                 ? Icons.visibility_off
                    //                 : Icons.visibility,
                    //             color: Colors.red,
                    //           ))),
                    //   keyboardType: TextInputType.visiblePassword,
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return 'Please enter your current password';
                    //     }
                    //     return null;
                    //   },
                    // ),
                    // SizedBox(height: 20),
                    Text(
                      'New Password',
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _newPasswordController,
                      obscureText: !newvisble,
                      obscuringCharacter: "*",
                      decoration: InputDecoration(
                          labelText: 'Enter New Password',
                          border: OutlineInputBorder(),
                          suffixIcon: IconButton(
                              onPressed: () {
                                if (newvisble == false) {
                                  newvisble = true;
                                } else {
                                  newvisble = false;
                                }
                                setState(() {});
                              },
                              icon: Icon(
                                newvisble == false
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.red,
                              ))),
                      keyboardType: TextInputType.visiblePassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your new password';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Confirm Password',
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: !confirmvisble,
                      obscuringCharacter: "*",
                      decoration: InputDecoration(
                          labelText: 'Confirm New Password',
                          border: OutlineInputBorder(),
                          suffixIcon: IconButton(
                              onPressed: () {
                                if (confirmvisble == false) {
                                  confirmvisble = true;
                                } else {
                                  confirmvisble = false;
                                }
                                setState(() {});
                              },
                              icon: Icon(
                                confirmvisble == false
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.red,
                              ))),
                      keyboardType: TextInputType.visiblePassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your new password';
                        }
                        if (value != _newPasswordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _resetPassword,
                        child:isSubmit==false? Text('Change Password',style: TextStyle(color: Colors.white),) : SpinKitThreeBounce(color: Colors.white, size: 12.0),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.red, // Set your button color here
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
