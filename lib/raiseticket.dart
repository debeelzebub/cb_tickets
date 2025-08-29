import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cb_ticket/api/api.dart';
import 'package:cb_ticket/api/db.dart';
import 'package:cb_ticket/bloc/raisedticketbloc/bloc/raise_bloc_bloc.dart';
import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cb_ticket/homepage.dart';
import 'package:cb_ticket/login.dart';
import 'package:cb_ticket/model/loginmodel.dart';
import 'package:cb_ticket/model/raisefileupload.dart';
import 'package:cb_ticket/model/raiseticketmodel.dart';
import 'package:intl/intl.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:lottie/lottie.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class RaiseTicketForm extends StatefulWidget {

  RaiseTicketForm({Key? key,}) : super(key: key);
  @override
  _RaiseTicketFormState createState() => _RaiseTicketFormState(
  );
}

class _RaiseTicketFormState extends State<RaiseTicketForm> {
  final _formKey = GlobalKey<FormState>();
  SharedPreferences? pref;
   String searchText = "";
  List<DepartmentMaster>? departmentMaster = [];
  List<BranchMaster>? branchMaster = [];
  List<BranchMaster>? filteredBranchList=[];
  List<CompanyMaster>? companyMaster = [];
  List<DepartmentMaster>? filtereddepartment = [];
  List<EmployeeMaster>? employeeMaster = [];
  List<EmployeeMaster>? filteremployee = [];
  List<IssueTypeMaster>? issueTypeMaster = [];
  List<IssueMaster>? issueMaster = [];
  List<IssueMaster>? filteredIssues = [];
  List<PriorityMaster>? priorityMaster = [];
  List<PriorityMaster>? filterpriority = [];
  List<StatusMaster>? statusMaster = [];
  List<StatusMaster>? filterstatus = [];
  List<RoleMaster>? roleMaster = [];
  List<RoleMaster>? filterrole = [];
  DateTime? tranDate;
  TextEditingController branchtext =TextEditingController();
  String? selectedIssueType;
  String? selectedbranchname;
  String? selectedIssue;
  String? others;
  String? selectedDepartment;
  String? selectedRole;
  String? selectedEmployee;
  String? selectedPriority;
  String? _selectedStatus;
  String? remarks;
  int status=0;
  int id=0;
  bool isenable = true;
  DateTime? targetDateTime;
  List<File> images = [];
  String? employeerole;
  String? employeer;
  String? department;
  String? branch;
  String? prority;
  bool? submit=false;
  List<EmployeeMaster> filtereempyList = [];
  String? selectedEmployeenam="";
  String? issue;
  String? type;
  String? company;
  ResponseData? userlist;   
  final picker = ImagePicker();
  XFile? image;
  ApiService apidata=ApiService();
  List list=[];
  String tandate="";
  String newdate="";
  String _dateTimeController="";
  bool tat=true;
  File? _imgFile;
   List<Map<String,dynamic>> info=[];
  Future<void> _pickTranDate() async {
    _dateTimeController="";
    tandate="";
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != tranDate)
      setState(() {
        targetDateTime=null;
        tranDate = picked;
        DateTime newDate = picked.add(Duration(hours: 4));
        DateTime now = DateTime.now();
    DateTime newDateTime = now.add(Duration(hours: 4));
  // Format the new DateTime object to the desired string format
  DateFormat newDateFormat = DateFormat("dd/MM/yyyy hh:mm a");
  DateFormat newDateFormat1 = DateFormat("yyyy-MM-dd'T'HH:mm:ss");
  String newDateString = newDateFormat.format(newDateTime);
  newdate = newDateFormat1.format(newDateTime);
  tandate=newDateString;
  // _dateTimeController="";
  // _dateTimeController=tandate;
       DateFormat format = DateFormat("yyyy-MM-dd'T'HH:mm:ss");
        
  DateTime dateTime = format.parse(newdate);
       targetDateTime= dateTime;
       setState(() {
         
       });
  // Print the new date and time
  print("attiem$newDateString");
      });
  }
    Future<void> _picktodayDate() async {
    tandate="";
    DateTime now = DateTime.now();
    DateFormat format = DateFormat("dd-MM-yyyy");
    String dateTime = format.format(now);
    tranDate=format.parse(dateTime);
    print("datatime $dateTime $tranDate");
    DateFormat newDateFormat = DateFormat("dd/MM/yyyy hh:mm a");
  DateFormat newDateFormat1 = DateFormat("yyyy-MM-dd'T'HH:mm:ss");
  String newDateString = newDateFormat.format(now);
  newdate = newDateFormat1.format(now);
  tandate=newDateString;
  // _dateTimeController="";
  // _dateTimeController=tandate;
       DateFormat formatt = DateFormat("yyyy-MM-dd'T'HH:mm:ss");
        
  DateTime dateTimee = formatt.parse(newdate);
       targetDateTime= dateTimee;
       setState(() {
         
       });
  // Print the new date and time
  print("attiem$newDateString");
  }
 
  Future<void> _pickTargetDateTime() async {
  _dateTimeController = "";
  
  // Step 1: Pick a Date
  final DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2101),
  );
  
  if (pickedDate != null) {
    // Step 2: Pick a Time
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    
    if (pickedTime != null) {
      // Combine the picked date and time into a DateTime object
      final DateTime targetDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );

      // Format the combined DateTime
      final String formattedDateTime =
          DateFormat('yyyy-MM-dd HH:mm a').format(targetDateTime);

      setState(() {
        _dateTimeController = formattedDateTime;
        this.targetDateTime = targetDateTime;
        print(targetDateTime);
      });
    }
  }
}

  
   Future<void> _pickImageFromGallery() async {
    final pickedFiles = await picker.pickMultiImage();
    if (pickedFiles != null) {
      for (var file in pickedFiles) {
        File compressedImage = await _compressImage(File(file.path));
        setState(() {
          images.add(compressedImage);
        });
      }
    }
  }
   void _removeImage(int index) {
    setState(() {
      images.removeAt(index);
    });
  }
  Future<void> _pickImageFromCamera() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      File compressedImage = await _compressImage(File(pickedFile.path));
      setState(() {
        images.add(compressedImage);
      });
    }
  }
   Future<File> _compressImage(File file) async {
    final bytes = file.readAsBytesSync();
    img.Image? image = img.decodeImage(bytes);
    if (image != null) {
      final compressedBytes = img.encodeJpg(image, quality: 70);
      final compressedFile = File(file.path + '_compressed.jpg')
        ..writeAsBytesSync(compressedBytes);
      return compressedFile;
    }
    return file;
  }


  @override
  void initState() {
    
     _fetchDataFromDB();
     _picktodayDate();
    super.initState();
  }
 void _fetchDataFromDB() async {
    final data = await SQlHelper.readData(id:1);
      info=data;
      print("....${info[0]["empname"]}  ${info[0]["empid"]}");
      int empid =info[0]["empid"];
     String branchname =info[0]["branchName"]??"";    
     branchtext=TextEditingController(text: branchname);
     context.read<RaiseBlocBloc>().add(RaisedTicketEvent(
        action:"1",
        createdBy:"$empid",
        token:"AxhRTcds3526RgTZ"));
     print("gfcg $id");
     setState((){});
  }

  void filterIssues(String? issueTypeId) {
    print("dyg $issueTypeId");
      if(issueTypeId !="3" ){
      type = issueTypeId;
      filteredIssues!.clear();
      filteredIssues = issueMaster!
          .where((issue) => issue.idIssueType.toString() == issueTypeId)
          .toList();
      }else{
         print(",,,,,,");
        DateTime now = DateTime.now();
        print(",,,,,,$now");
       
    DateFormat newDateFormat = DateFormat("dd/MM/yyyy hh:mm a");
    String newDateString = newDateFormat.format(now);
    _dateTimeController=newDateString;
    print(",,,,,,$_dateTimeController");
      }
    setState(() {
      
    });
  
  }

  void filterdata(String? issueid) {
    filtereddepartment!.clear();
    filteremployee!.clear();
    filterpriority!.clear();
    filterrole!.clear();
    issue = issueid;
    setState(() {
      List<IssueMaster> filteredIssuess = filteredIssues!
          .where((issue) => issue.idIssue.toString() == issueid)
          .toList();
      print("issue id ${filteredIssuess[0].issue}");
      // Use sets to track unique department and employee IDs
      Set<int> uniqueDepartmentIds = {};
      Set<int> uniqueEmployeeIds = {};
      Set<int> uniquepriortyIds = {};
      Set<int> uniqueroleids = {};

      // Iterate through departmentMaster to find matching departments
      for (int i = 0; i < departmentMaster!.length; i++) {
        for (int j = 0; j < filteredIssuess.length; j++) {
          if (departmentMaster![i].idDepartment ==
              filteredIssuess[j].idDepartment) {
            department = filteredIssues![j].idDepartment.toString();
            company = filteredIssues![j].idCompany.toString();
           
            // Add department to filtereddepartment if its ID hasn't been added yet
            if (!uniqueDepartmentIds
                .contains(departmentMaster![i].idDepartment)) {
              filtereddepartment!.add(departmentMaster![i]);
              uniqueDepartmentIds.add(departmentMaster![i].idDepartment!);
              break; // Exit inner loop once a department is added
            }
          }
        }
      }
      // Iterate through employeeMaster to find matching employees
      for (int i = 0; i < employeeMaster!.length; i++) {
        for (int j = 0; j < filteredIssuess.length; j++) {
          if (employeeMaster![i].idEmployee == filteredIssuess[j].idEmployee) {
            employeer = filteredIssues![j].idEmployee.toString();
            // Add employee to filteremployee if their ID hasn't been added yet
            if (!uniqueEmployeeIds.contains(employeeMaster![i].idEmployee)) {
              print("enterrredddddd ${employeeMaster![i].employeeCode}");
              filteremployee!.add(employeeMaster![i]);
              uniqueEmployeeIds.add(employeeMaster![i].idEmployee!);
              break; // Exit inner loop once an employee is added
            }
          }
        }
      }
      for (int i = 0; i < priorityMaster!.length; i++) {
        for (int j = 0; j < filteredIssuess.length; j++) {
          if (priorityMaster![i].idPriority == filteredIssuess[j].idPriority) {
            prority = filteredIssues![j].idPriority.toString();
            // Add employee to filteremployee if their ID hasn't been added yet
            if (!uniquepriortyIds.contains(priorityMaster![i].idPriority)) {
              print("enterrredddddd ${priorityMaster![i].idPriority}");
              filterpriority!.add(priorityMaster![i]);
              uniquepriortyIds.add(priorityMaster![i].idPriority!);
              break; // Exit inner loop once an employee is added
            }
          }
        }
      }
      for (int i = 0; i < roleMaster!.length; i++) {
        for (int j = 0; j < filteremployee!.length; j++) {
          if (roleMaster![i].idRole == filteremployee![j].idRole) {
            employeerole = filteremployee![j].idRole.toString();
            // Add employee to filteremployee if their ID hasn't been added yet
            if (!uniqueroleids.contains(roleMaster![i].idRole)) {
              print("enterrredddddd ${roleMaster![i].idRole}");
              filterrole!.add(roleMaster![i]);
              uniqueroleids.add(roleMaster![i].idRole!);
              break; // Exit inner loop once an employee is added
            }
          }
        }
      }
        
      isenable = filteredIssuess[0].isAllowedForEditAssign!;
      DateTime now = DateTime.now();
      String time = filteredIssuess[0].taTinHours.toString().split(":").first;
      int hrs=int.parse(time);
      print("tatinhrs $hrs");
    DateTime newDateTime = now.add(Duration(hours:hrs ));
    DateFormat newDateFormat = DateFormat("dd/MM/yyyy hh:mm a");
    String newDateString = newDateFormat.format(newDateTime);
    _dateTimeController=newDateString;
       tat=filteredIssues![0].isAllowedForEditTAT!;
       
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.red,
      ),
      body: BlocBuilder<RaiseBlocBloc, RaiseBlocState>(
        builder: (context, state) {
          if (state is RaiseBlocLoading) {
             selectedbranchname ="${info[0]["idBranch"]}" ;
             selectedIssueType ='3';
             type='3';
            return const Center(child: CircularProgressIndicator());
          } else if (state is RaiseBlocSuccess) {
            issueMaster = state.issueMaster;
            departmentMaster = state.departmentMaster;
            employeeMaster = state.employeeMaster;
            roleMaster = state.roleMaster;
            priorityMaster = state.priorityMaster;
            statusMaster = state.statusMaster;
            branchMaster=state.branchMaster;
           
            // branch=selectedDepartment;
            return info.isNotEmpty? SingleChildScrollView(
              child: Stack(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height / 2.5,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.red,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30)),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text('Raise Ticket',
                              textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold)),
                            ),
                            SizedBox(
                              height: 10,
                              child: Divider(),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color:tranDate == null?Color.fromARGB(255, 180, 178, 178) :Colors.red),
                              ),
                              child: ListTile(
                                title: const Text('Transaction Date'),
                                subtitle: Text(tranDate == null
                                    ? 'Select Date'
                                    : tranDate!
                                        .toLocal()
                                        .toString()
                                        .split(' ')[0]),
                                onTap: () {
                                  tranDate=null;
                                  _dateTimeController="";
                                  targetDateTime=null;
                                  newdate="";
                                  setState(() {
                                    _pickTranDate();
                                  });
                                  
                                },
                                trailing: const Icon(Icons.calendar_month,    
                                    color: Colors.red),
                              ),
                            ),
                            const SizedBox(height:8),
                            Text("Branch name",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                         DropdownButtonFormField<String>(
                              value: selectedbranchname,
                              hint: const Text('Select Branch'),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedbranchname = newValue;
                                  // branch=newValue;
                                  print("branchname $selectedbranchname");
                                });
                              },
                              items: state.branchMaster!
                                  .map<DropdownMenuItem<String>>(
                                      (BranchMaster value) {
                                return DropdownMenuItem<String>(
                                  value: value.idbranch.toString(),
                                  child: Text(value.branchname!),
                                );
                              }).toList(),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please select an branch';
                                }
                                return null;
                              },
                              decoration:  InputDecoration(
                                border: OutlineInputBorder(),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color:selectedIssueType == null? Color.fromARGB(255, 180, 178, 178):Colors.red),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                              ),
                            ),
                            

                            // TextFormField(
                            //   controller: branchtext,
                            //   autofocus: false,
                            //   maxLines: 1,
                            //   readOnly: true,
                            //   decoration:  InputDecoration(
                            //     labelText: 'Branch Name',
                            //     border: OutlineInputBorder(),
                            //     enabledBorder: OutlineInputBorder(
                            //       borderSide:
                            //       BorderSide(color:branchtext.text.isEmpty? Color.fromARGB(255, 180, 178, 178):Colors.red),
                            //     ),
                            //     focusedBorder: OutlineInputBorder(
                            //       borderSide:
                            //       BorderSide(color: Colors.red),
                            //     ),
                            //   ),

                            // ),
                            
                            const SizedBox(height: 8),
                            Text("Issue Type",style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                            DropdownButtonFormField<String>(
                              value: selectedIssueType,
                              hint: const Text('Select Issue Type'),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedIssueType = newValue;
                                  selectedIssue = null;
                                  selectedDepartment = null;
                                  selectedEmployee = null;
                                  selectedRole = null;
                                  selectedPriority = null;
                                  filterIssues(newValue);
                                  tat=true;
                                  print("issuetype $selectedIssueType");
                                
                                });
                              },
                              items: state.issueTypeMaster!
                                  .map<DropdownMenuItem<String>>(
                                      (IssueTypeMaster value) {
                                return DropdownMenuItem<String>(
                                  value: value.idIssueType.toString(),
                                  child: Text(value.issueType!),
                                );
                              }).toList(),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please select an issue type';
                                }
                                return null;
                              },
                              decoration:  InputDecoration(
                                border: OutlineInputBorder(),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color:selectedIssueType == null? Color.fromARGB(255, 180, 178, 178):Colors.red),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            selectedIssueType == '3'
                                ? TextFormField(
                                    autofocus: true,
                                    maxLines: 3,
                                    textInputAction: TextInputAction.done,
                                    onFieldSubmitted: (value) {
                                      FocusManager.instance.primaryFocus!.unfocus();
                                    },
                                    decoration:  InputDecoration(
                                      labelText: 'Specify Issue',
                                      border: OutlineInputBorder(),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color:others ==null? Color.fromARGB(255, 180, 178, 178):Colors.red),
                                      ),
                                      
                                      focusedBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: Colors.red),
                                      ),
                                    ),
                                    onChanged: (value) {
                                      others = value;
                                    },
                                  )
                                : const SizedBox(),
                            const SizedBox(
                              height: 8,
                            ),
                             Text("Issue",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                            DropdownButtonFormField<String>(
                              
                              isExpanded: true,
                              value: selectedIssue,
                              hint: const Text('Select Issue'),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedIssue = newValue;
                                  filterdata(selectedIssue);
                                  
                                  // Update selected department based on issue change
                                  if (selectedIssueType != '3') {
                                    // Filter and set the appropriate department value
                                    selectedDepartment = filtereddepartment!
                                        .firstWhere(
                                          (department) =>
                                              department.idDepartment ==
                                              filteredIssues!
                                                  .firstWhere(
                                                    (issue) =>
                                                        issue.idIssue
                                                            .toString() ==
                                                        selectedIssue,
                                                    orElse: () => IssueMaster(),
                                                  )
                                                  .idDepartment,
                                          orElse: () => DepartmentMaster(),
                                        )
                                        .department;
                                    selectedEmployee = filteremployee!
                                        .firstWhere(
                                          (department) =>
                                              department.idEmployee ==
                                              filteredIssues!
                                                  .firstWhere(
                                                    (issue) =>
                                                        issue.idIssue
                                                            .toString() ==
                                                        selectedIssue,
                                                    orElse: () => IssueMaster(),
                                                  )
                                                  .idEmployee,
                                          orElse: () => EmployeeMaster(),
                                        )
                                        .firstName;
                            
                                    print(
                                        "selectedrole $employeerole,$selectedRole");
                                    selectedRole = filterrole!
                                        .firstWhere(
                                          (department) =>
                                              department.idRole ==
                                              filteremployee!
                                                  .firstWhere(
                                                    (issue) =>
                                                        issue.idRole
                                                            .toString() ==
                                                        employeerole,
                                                    orElse: () =>
                                                        EmployeeMaster(),
                                                  )
                                                  .idRole,
                                          orElse: () => RoleMaster(),
                                        )
                                        .role;
                                  } else {
                                    // Use state to set the department based on the issue
                                    selectedDepartment = state.departmentMaster!
                                        .firstWhere(
                                          (department) =>
                                              department.idDepartment ==
                                              state.issueMaster!
                                                  .firstWhere(
                                                    (issue) =>
                                                        issue.idIssue
                                                            .toString() ==
                                                        selectedIssue,
                                                    orElse: () => IssueMaster(),
                                                  )
                                                  .idDepartment,
                                          orElse: () => DepartmentMaster(),
                                        )
                                        .department;
                                    selectedEmployee = state.employeeMaster!
                                        .firstWhere(
                                          (department) =>
                                              department.idEmployee ==
                                              state.issueMaster!
                                                  .firstWhere(
                                                    (issue) =>
                                                        issue.idIssue
                                                            .toString() ==
                                                        selectedIssue,
                                                    orElse: () => IssueMaster(),
                                                  )
                                                  .idEmployee,
                                          orElse: () => EmployeeMaster(),
                                        )
                                        .firstName;
                                  }
                                  selectedRole = state.roleMaster!
                                      .firstWhere(
                                        (department) =>
                                            department.idRole ==
                                            state.employeeMaster!
                                                .firstWhere(
                                                  (issue) =>
                                                      issue.idRole.toString() ==
                                                      employeerole,
                                                  orElse: () =>
                                                      EmployeeMaster(),
                                                )
                                                .idRole,
                                        orElse: () => RoleMaster(),
                                      )
                                      .role;
                                  selectedPriority = state.priorityMaster!
                                      .firstWhere(
                                        (department) =>
                                            department.idPriority ==
                                            state.issueMaster!
                                                .firstWhere(
                                                  (issue) =>
                                                      issue.idIssue
                                                          .toString() ==
                                                      selectedIssue,
                                                  orElse: () => IssueMaster(),
                                                )
                                                .idPriority,
                                        orElse: () => PriorityMaster(),
                                      )
                                      .priority;
                                });
                              },
                              
                              items: selectedIssueType != '3'
                                  ? filteredIssues!
                                      .map<DropdownMenuItem<String>>(
                                          (IssueMaster value) {
                                      return DropdownMenuItem<String>(
                                        // enabled: isenable,
                                        value: value.idIssue.toString(),
                                        child: SizedBox(
                                            width: 270,
                                            child: Text(value.issue!,
                                                overflow:
                                                    TextOverflow.ellipsis)),
                                      );
                                    }).toList()
                                  : list
                                      .map<DropdownMenuItem<String>>(
                                          ( value) {
                                      return DropdownMenuItem<String>(
                                        enabled: false,
                                        value: value,
                                        child: SizedBox(
                                            width: 270,
                                            child: Text(value.issue!,
                                                overflow:
                                                    TextOverflow.ellipsis)),
                                      );
                                    }).toList(),
                              
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please select an issue';
                                }
                                return null;
                              },
                              decoration:  InputDecoration(
                                border: OutlineInputBorder(),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color:selectedIssue==null?Color.fromARGB(255, 180, 178, 178) : Colors.red),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                             Text("Department",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                            DropdownButtonFormField<String>(
                              value: selectedDepartment,
                              hint: const Text('Select department'),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedDepartment = newValue;
                                  department=newValue;
                                   final selectedDept = departmentMaster!.firstWhere(
                                            (dept) => dept.idDepartment.toString() == newValue, 
                                            orElse: () => departmentMaster![0],
                                          );

                                          // If found, assign the corresponding company ID
                                          company = selectedDept.idCompany.toString();
                                                                          print("$department");
                                });
                              },
                              items: selectedIssueType != '3'
                                  ? filtereddepartment!
                                      .map<DropdownMenuItem<String>>(
                                          (DepartmentMaster value) {
                                      return DropdownMenuItem<String>(
                                        enabled: isenable,
                                        value: value.department,
                                        child: Text(value.department!),
                                      );
                                    }).toList()
                                  : state.departmentMaster!
                                  .map<DropdownMenuItem<String>>(
                                      (DepartmentMaster value) {
                                return DropdownMenuItem<String>(
                                  value: value.idDepartment.toString(),
                                  child: Text(value.department!),
                                );
                              }).toList(),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please select an department';
                                }
                                return null;
                              },
                              decoration:  InputDecoration(
                                border: OutlineInputBorder(),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: selectedDepartment==null?Color.fromARGB(255, 180, 178, 178) :Colors.red),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                             Text("Employee name",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                            // DropdownButtonFormField<String>(
                            //   value: selectedEmployee,
                            //   isExpanded: true,
                            //   hint: const Text('Select employee'),
                            //   onChanged: (String? newValue) {
                            //     setState(() {
                            //       selectedEmployee = newValue;
                            //       employeer=newValue;
                            //     });
                            //   },
                            //   items: selectedIssueType != '3'
                            //       ? filteremployee!
                            //           .map<DropdownMenuItem<String>>(
                            //               (EmployeeMaster value) {
                            //           return DropdownMenuItem<String>(
                            //             enabled: isenable,
                            //             value: value.firstName,
                            //             child: Text(
                            //                 "${value.firstName} ${value.middleName} ${value.lastName}",style: TextStyle(fontSize: 13),),
                            //           );
                            //         }).toList()
                            //       : state.employeeMaster!
                            //       .map<DropdownMenuItem<String>>(
                            //           (EmployeeMaster value) {
                            //     return DropdownMenuItem<String>(
                            //       value: value.idEmployee.toString(),
                            //       child: SizedBox(
                            //         width: 270,
                            //         child: Text(
                            //                   "${value.firstName} ${value.middleName} ${value.lastName}",
                            //                   softWrap: true,overflow:
                            //                           TextOverflow.ellipsis
                            //                ),
                            //       ),
                            //     );
                            //   }).toList(),
                            //   validator: (value) {
                            //     if (value == null || value.isEmpty) {
                            //       return 'Please select an employee';
                            //     }
                            //     return null;
                            //   },
                            //   decoration:  InputDecoration(
                            //     border: OutlineInputBorder(),
                            //     enabledBorder: OutlineInputBorder(
                            //       borderSide: BorderSide(color:selectedEmployee==null? Color.fromARGB(255, 180, 178, 178) :Colors.red),
                            //     ),
                            //     focusedBorder: OutlineInputBorder(
                            //       borderSide: BorderSide(color: Colors.red),
                            //     ),
                            //   ),
                            // ),
                            GestureDetector(
                                    onTap: () { 
                                      // selectedIssueType != '3'?
                                      _showModalBottomSheet1(context);
                                      // :ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Employee can't change")));;
                                      setState(() {
                                        filtereempyList.clear();
                                      });
                                    },
                                    child: Container( 
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 16),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: selectedEmployeenam == ""
                                              ? Color.fromARGB(
                                                  255, 180, 178, 178)
                                              : Colors.red,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            width: MediaQuery.of(context).size.width/1.7,
                                            child: Text(selectedEmployeenam!=""?"$selectedEmployeenam":"Select Employee",
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                color:selectedEmployeenam==""
                                                  ? const Color.fromARGB(255, 94, 93, 93)
                                                  : Colors.black,
                                                    fontWeight: FontWeight.bold
                                              ),
                                            ),
                                          ),
                                          Icon(Icons.arrow_drop_down,color:selectedIssueType != '3'
                                                  ? Colors.grey
                                                  : const Color.fromARGB(255, 48, 47, 47),),
                                        ],
                                      ),
                                    ),
                                  ),
                                  
                            const SizedBox(height: 8),
                             Text("Role",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                            DropdownButtonFormField<String>(
                              value: selectedRole,
                              hint: const Text('Select Role'),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedRole = newValue;
                                  employeerole=newValue;
                                });
                              },
                              items: selectedIssueType != '3'
                                  ? filterrole!.map<DropdownMenuItem<String>>(
                                      (RoleMaster value) {
                                      return DropdownMenuItem<String>(
                                        enabled: isenable,
                                        value: value.role,
                                        child: Text(value.role!,softWrap: true,),
                                      );
                                    }).toList()
                                  : state.roleMaster!
                                  .map<DropdownMenuItem<String>>(
                                      (RoleMaster value) {
                                return DropdownMenuItem<String>(
                                  value: value.idRole.toString(),
                                  child: Text(value.role!),
                                );
                              }).toList(),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please select an Role';
                                }
                                return null;
                              },
                              decoration:  InputDecoration(
                                border: OutlineInputBorder(),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color:selectedRole ==null?Color.fromARGB(255, 180, 178, 178) : Colors.red),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                             Text("Priority",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                            DropdownButtonFormField<String>(
                              
                              value: selectedPriority,
                              hint: const Text('Select priority'),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedPriority = newValue;
                                  prority=newValue;
                                });
                              },
                              items: selectedIssueType != '3'
                                  ? filterpriority!
                                      .map<DropdownMenuItem<String>>(
                                          (PriorityMaster value) {
                                      return DropdownMenuItem<String>(
                                        enabled: isenable,
                                        value: value.priority,
                                        child: Text(value.priority!),
                                      );
                                    }).toList()
                                  : state.priorityMaster!
                                  .map<DropdownMenuItem<String>>(
                                      (PriorityMaster value) {
                                return DropdownMenuItem<String>(
                                  value: value.idPriority.toString(),
                                  child: Text(value.priority!),
                                );
                              }).toList(),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please select an Priority';
                                }
                                return null;
                              },
                              decoration:  InputDecoration(
                                border: OutlineInputBorder(),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color:selectedPriority==null?Color.fromARGB(255, 180, 178, 178) : Colors.red),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            TextFormField(
                              textInputAction: TextInputAction.done,
                                    onFieldSubmitted: (value) {
                                      FocusManager.instance.primaryFocus!.unfocus();
                                    },
                              decoration:  InputDecoration(
                                labelText: 'Remarks',
                                border: OutlineInputBorder(),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color:remarks==null?Color.fromARGB(255, 180, 178, 178) : Colors.red),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                              ),
                              maxLines: 3,
                              onChanged: (value) {
                                remarks = value;
                              },
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color:_dateTimeController==""?Color.fromARGB(255, 180, 178, 178) : Colors.red)),
                              child: ListTile(
                                title: const Text('Target Date Time'),
                                subtitle: Text(_dateTimeController == ""
                                    ? 'Select Date'
                                    : _dateTimeController),
                                onTap:tat==true? _pickTargetDateTime:null,
                                trailing: const Icon(
                                  Icons.calendar_month,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: _pickImages,
                              child: const Text('Upload Images/Docs',
                                  style: TextStyle(color: Colors.white)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                              ),
                            ),
                             images.isNotEmpty
                ? Wrap(
                    spacing: 10,
                    children: images.asMap().entries.map((entry) {
                      int index = entry.key;
                      File image = entry.value;
                      return Stack(
                        children: [
                          Image.file(
                            image,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: GestureDetector(
                              onTap: () => _removeImage(index),
                              child: Icon(
                                Icons.close,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  )
                : Text('No images selected'),
                           ElevatedButton(
                            onPressed: () async {
                              int branchId =  int.parse(selectedbranchname!);
                              int departmentId = department != null ? int.parse(department!) : 0;
                              int roleId = employeerole != null ? int.parse(employeerole!) : 0;
                              int employer = employeer != null ? int.parse(employeer!) : 0;
                              int priorityId = prority != null ? int.parse(prority!) : 0;
                              int issueId = issue != null ? int.parse(issue!) : 0;
                              int typeId = type != null ? int.parse(type!) : 0;
                              int companyId = company != null ? int.parse(company!) : 0;
                              print("..$type,$branchId,$departmentId,$roleId,$employer,$priorityId,$issueId,$typeId,$companyId,$remarks,$tranDate");
                              
                              List<Fileupload> fileList = images.map((file) {
                                final bytes = file.readAsBytesSync();
                                final base64data = base64Encode(bytes);
                                final filename = file.path.split('/').last;
                                final filetype = file.path.split('.').last;
                                return Fileupload(filename: filename, base64: base64data, filetype: filetype);
                              }).toList();
                                print("");
                              if (type != null && remarks != null && tranDate != null&& departmentId !=0 && employer !=0&& roleId !=0 && priorityId !=0) {
                                submit = true;
                                setState(() {});
                                
                                final response = await postraiseticket(
                                  idrole: roleId,
                                  idstatus: 1,
                                  transdate: DateFormat('yyyy-MM-dd').format(tranDate!),
                                  issuetypes: selectedIssueType!,
                                  other: others == "" ? null : others,
                                  remark: remarks!,
                                  timedate: DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(targetDateTime!),
                                  idDepartment: departmentId,
                                  idEmployee: employer,
                                  idIssue: issueId,
                                  idIssueType: typeId,
                                  idPriority: priorityId,
                                  idcompany: companyId,
                                  fileList: fileList,
                                  idbranch: branchId
                                );

                                if (response == "Success") {
                                  submit = false;
                                  setState(() {
                                    
                                  });
                                  print('Form Submitted');
                                  
                                } else {
                                  setState(() {
                                    
                                    submit = false;
                                  });
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Please fill all the fields.")),
                                );
                              }
                            },
                            child: submit == false
                                ? const Text('Submit', style: TextStyle(color: Colors.white))
                                : SpinKitThreeBounce(color: Colors.white, size: 12.0),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                          ),
                        ),
 // Add other form fields or widgets here
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ):Center(child:CircularProgressIndicator(),);
          } else if (state is RaiseBlocFailure) {
            return Center(child: Text('Failed to load data: ${state.error}'));
          } else {
            return Container();
          }
        },
      ),
    );
  }
  Future<void> _pickImages() async {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Gallery'),
                onTap: () {
                  _pickImageFromGallery();
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_camera),
                title: Text('Camera'),
                onTap: () {
                  _pickImageFromCamera();
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }
  Future<String> postraiseticket(
      {
      required List<Fileupload> fileList,
      required String? other,
      required int idDepartment,
      required int idEmployee,
      required int idIssue,
      required int idIssueType,
      required int idPriority,
      required int idcompany,
      required int idrole,
      required int idstatus,
      required int idbranch,
      required String issuetypes,
      required String remark,
      required String timedate,
      required String transdate}) async {
        List<Map<String, dynamic>> files = fileList.map((file) => file.toJson()).toList();
        print("emp ${info[0]["empid"]}");
        int id=info[0]["idBranch"];
        int empid=info[0]["empid"];
    Map data = {
      "TranDate": transdate,
      "idTicket": 0,
      "idIssueType": idIssueType,
      "idCompany": idcompany,
      "idBranch":idbranch,
      "idPriority": idPriority,
      "idDepartment": idDepartment,
      "idIssue": idIssue,
      "idRole": idrole,
      "idEmployee": idEmployee,
      "IssueType": issuetypes,
      "idStatus": idstatus,
      "Others": others,
      "Remarks": remark,
      "TargetDateTime": timedate,
      "Action": 1,
      "CreatedBy":empid,
      "FilesList": files
    };
    String body = json.encode(data);
    var url = Uri.parse('115.242.226.138:86api/LoginUser/RaiseTicket');

    final response = await http.post(
      url,
      body: body,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        
      },
    );
    print("dataaaaa ${response.body}");
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      if (data != null && data['data'] != null) {
  final Map<String, dynamic> nestedData = data['data'];

  if (nestedData['dataTable1'][0]["status"] == 1) {
    
    CoolAlert.show(
      context: context,
      type: CoolAlertType.success,
      text: "${nestedData['dataTable1'][0]["statusMsg"]}",
      backgroundColor: Colors.green,
      confirmBtnColor: Colors.green,
      animType: CoolAlertAnimType.slideInRight,
      onConfirmBtnTap: (){
        setState(() {
      Navigator.pop(context);
    });
      }
      );
    // Process dataTable1
    return "Success";
  }
      else{
        CoolAlert.show(
        context: context,
        type: CoolAlertType.error,
        // autoCloseDuration: Duration(seconds:2),
        animType: CoolAlertAnimType.slideInDown,
        text: "${nestedData['dataTable1'][0]["statusMsg"]}",
        onConfirmBtnTap: (){
          Navigator.pop(context);
        setState(() {
          
    });
      }
      );
      return "failed";
      }
      }
      else{
        CoolAlert.show(
        context: context,
        type: CoolAlertType.error,
        // autoCloseDuration: Duration(seconds: 5),
        animType: CoolAlertAnimType.slideInDown,
        text: "Your ticket raise failed!",
        onConfirmBtnTap: (){
        setState(() {
      Navigator.pop(context);
    });
      }
      );
        return "failed";
      }
     
    } else {
      CoolAlert.show(
        context: context,
        type: CoolAlertType.error,
        // autoCloseDuration: Duration(seconds: 5),
       animType: CoolAlertAnimType.slideInDown,
        text: "Your ticket raise failed!",
        onConfirmBtnTap: (){
        setState(() {
      Navigator.pop(context);
    });
      }
      );
      return "failed";
    }
  }
  Future<String> poststatus(
      {
      required String image,
      required int status,}) async {
        print("id ${info[0]["idBranch"]}");
        int id=info[0]["idBranch"];
        int cid = info[0]["cid"];
    Map data = {
        "Action":1,
        "idCompany":cid,
        "CreatedBy":"1",
        "Image":image,
        "idBranch":id,
        "idBranchStatus":status
        };
    String body = json.encode(data);
    var url = Uri.parse('http://115.242.226.138:86 /api/LoginUser/DailyBranchStatus');

    final response = await http.post(
      url,
      body: body,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
    print("respondsssss ${response.body}");
    if (response.statusCode == 200) {
      pref = await SharedPreferences.getInstance();
      pref!.setInt('status',status);
      return "Success";
    } else {
      return "failed";
    }
  }
  void _showModalBottomSheet1(BuildContext context) {
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return  StatefulBuilder(
          builder: (context,stater) {
            return SingleChildScrollView(
                  child: Container(
                    height: MediaQuery.of(context).size.height/1.3,
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(top:8.0,bottom: 8.0,left:15,right: 15),
                          child: TextField(
                            decoration: InputDecoration(
                              labelText: 'Search Employee',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.search, color: Colors.red),
                            ),
                            
                            onChanged: (String val){
                              searchText=val;
                              print("data $searchText");
                              final lowerCaseQuery = searchText.toLowerCase();
                              filtereempyList = employeeMaster!.where((employee) {
        final empf= employee.firstName!
            .toLowerCase()??"";
            final empm= employee.middleName!
            .toLowerCase()??"";
            final empl= employee.lastName!
            .toLowerCase()??"";
             return empf.contains(lowerCaseQuery) || empm.contains(lowerCaseQuery) || empl.contains(lowerCaseQuery);
      }).toList();
                              stater(() {
                                
                              });
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: MediaQuery.sizeOf(context).height/1.7,
                            child: filtereempyList.isNotEmpty
                                ? ListView.builder(
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: filtereempyList.length,
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                         onTap: () {
                                            employeer = filtereempyList[index]
                                                .idEmployee
                                                .toString();
                                            selectedEmployeenam =
                                               "${filtereempyList[index]
                                                    .firstName}${filtereempyList[index]
                                                    .middleName} ${filtereempyList[index]
                                                    .lastName}";
                                            setState(() {
                                              print(
                                                  "dataaa $selectedEmployee ,$selectedEmployeenam");
                                            });
                                            Navigator.pop(
                                                context); // Close the bottom sheet
                                          },
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SizedBox(
                                            child: Text(
                                              "${filtereempyList[index].firstName!}${filtereempyList[index].middleName!} ${filtereempyList[index].lastName!}",
                                              style: TextStyle(fontSize: 14),
                                            ),
                                           
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                :selectedIssueType != '3'?ListView.separated(
                                    itemCount: filteremployee!.length,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                        onTap: () {
                                            employeer = filteremployee![index]
                                                .idEmployee
                                                .toString();
                                            selectedEmployeenam =
                                               "${filteremployee![index]
                                                    .firstName}${filteremployee![index]
                                                    .middleName} ${filteremployee![index]
                                                    .lastName}";
                                            setState(() {
                                              print(
                                                  "dataaa $selectedEmployee ,$selectedEmployeenam");
                                            });
                                            Navigator.pop(
                                                context); // Close the bottom sheet
                                          },
                                       
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SizedBox(
                                            child: Text(
                                               "${employeeMaster![index].firstName!}${employeeMaster![index].middleName!} ${employeeMaster![index].lastName!}",
                                                style: TextStyle(fontSize: 14)),
                                             ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return Divider(indent:10,
                                      endIndent: 20,);
                                    },
                                  ) :ListView.separated(
                                    itemCount: employeeMaster!.length,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                        onTap: () {
                                            employeer = employeeMaster![index]
                                                .idEmployee
                                                .toString();
                                            selectedEmployeenam =
                                               "${employeeMaster![index]
                                                    .firstName}${employeeMaster![index]
                                                    .middleName} ${employeeMaster![index]
                                                    .lastName}";
                                            setState(() {
                                              print(
                                                  "dataaa $selectedEmployee ,$selectedEmployeenam");
                                            });
                                            Navigator.pop(
                                                context); // Close the bottom sheet
                                          },
                                       
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SizedBox(
                                            child: Text(
                                               "${employeeMaster![index].firstName!}${employeeMaster![index].middleName!} ${employeeMaster![index].lastName!}",
                                                style: TextStyle(fontSize: 14)),
                                             ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return Divider(indent:10,
                                      endIndent: 20,);
                                    },
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
          }
        );
          },
        );
        setState(() {
          
        });
  }
  filterTickets(String query) {
    final lowerCaseQuery = query.toLowerCase();
    setState(() {
      filtereempyList = employeeMaster!.where((employee) {
        final empf= employee.firstName!
            .toLowerCase()??"";
            final empm= employee.middleName!
            .toLowerCase()??"";
            final empl= employee.lastName!
            .toLowerCase()??"";
             return empf.contains(lowerCaseQuery) || empm.contains(lowerCaseQuery) || empl.contains(lowerCaseQuery);
      }).toList();
    searchText = query;
    print("search $searchText ${filtereempyList.length}");
    });
    setState(() {
      
    });
  }
}
