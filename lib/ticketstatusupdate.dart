import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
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
import 'package:cb_ticket/model/ticketstatus.dart';
import 'package:cb_ticket/raiseticket.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:cool_alert/cool_alert.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_searchable_dropdown/flutter_searchable_dropdown.dart';

class FormScreen extends StatefulWidget {
  final int? deptid;
  final int? roleid;
  final int? empid;
  final int? cmpid;
  final int? ticketid;
  final int? myid;
  final int? isallowedit;
  final int val;

  FormScreen(
      {Key? key,
      this.deptid,
      this.empid,
      this.roleid,
      this.cmpid,
      this.ticketid,
      this.myid,
      required this.isallowedit,
      required this.val})
      : super(key: key);
  @override
  _FormScreenState createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  SharedPreferences? pref;
  List<DepartmentMaster>? departmentMaster = [];
  List<BranchMaster>? branchMaster = [];
  List<CompanyMaster>? companyMaster = [];
  List<EmployeeMaster>? employeeMaster = [];
  List<EmployeeMaster>? filteremployee = [];
  List<IssueTypeMaster>? issueTypeMaster = [];
  List<IssueMaster>? issueMaster = [];
  List<PriorityMaster>? priorityMaster = [];
  List<StatusMaster>? statusMaster = [];
  List<RoleMaster>? roleMaster = [];
  DateTime? tranDate;
  TextEditingController imagename = TextEditingController();
  String? selectedIssueType;
  String? selectedbranchname;
  String? selectedIssue;
  String? others;
  String? selectedDepartment;
  String? selectedDepartmentname ="";
  String? selectedRole;
  String? selectedEmployee;
  String? selectedEmployeenam="";
  String? selectedPriority;
  String? _selectedStatus;
  String? _selectedStatusname;
  bool loading =false;
  TextEditingController remarks = TextEditingController();
  int status = 0;
  int id = 0;
  bool isenable = true;
  DateTime? targetDateTime;
  List<File> images = [];
  String? employeerole;
  String? employeer;
  String? department;
  String? branch;
  String? prority;
  bool? submit = false;
  String? issue;
  String? type;
  String? company;
  ResponseData? userlist;
  final picker = ImagePicker();
  XFile? image;
  List<DepartmentMaster> filteredepartList = [];
  List<EmployeeMaster> filtereempyList = [];
  ApiService apidata = ApiService();
  List list = [];
  String tandate = "";
  String newdate = "";
  String _dateTimeController = "";
  bool tat = true;
  File? _imgFile;
  List<MasterData> statuslist = [];
  List<Map<String, dynamic>> info = [];
  List<String> remarkss = ['Others', 'Remarks1', 'Remarks2', 'Remarks3'];
  Future<void> _pickImageFromGallery() async {
    final pickedFiles = await picker.pickMultiImage();
    if (pickedFiles != null) {
      for (var file in pickedFiles) {
        File compressedImage = await _compressImage(File(file.path));
        print("compress ${compressedImage.path}");
        imagename = TextEditingController(
            text: compressedImage.path.toString().split("/").last);
        setState(() {
          images.add(compressedImage);
        });
      }
    }
  }

  void _removeImage(int index) {
    setState(() {
      imagename.clear();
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
    print("edittt${widget.isallowedit} ${widget.val}");
    _fetchDataFromDB();
    super.initState();
  }

  void _fetchDataFromDB() async {
    final data = await SQlHelper.readData(id: 1);
    info = data;
    print("....${info[0]["empname"]}  ${info[0]["empid"]}");
    String branchname = info[0]["branchName"] ?? "";
    int empid = info[0]["empid"];
    context.read<RaiseBlocBloc>().add(RaisedTicketEvent(
        action: "1", createdBy: "$empid", token: "AxhRTcds3526RgTZ"));
    print("gfcg $id");
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<RaiseBlocBloc, RaiseBlocState>(
          listener: (context, state) {
            if (state is MyTicketStatusBlocLoading) {}
            if (state is MyTicketStatusBlocSuccess) {
              statuslist = state.statusticket!;
              print("statuslist //${statuslist.length}");
            }
            if (state is MyTicketStatusBlocFailure) {}
          },
        ),
        BlocListener<RaiseBlocBloc, RaiseBlocState>(
          listener: (context, state) {
          if (state is RaiseBlocLoading) {
              if (widget.ticketid != 0) {
                selectedEmployee = "${widget.empid}";
                selectedDepartment = "${widget.deptid}";
                selectedRole = "${widget.roleid}";
              }
              setState(() {
                loading=true;
              });
            }
            else if (state is RaiseBlocSuccess) {
              issueMaster = state.issueMaster;
              departmentMaster = state.departmentMaster;
              employeeMaster = state.employeeMaster;
              roleMaster = state.roleMaster;
              priorityMaster = state.priorityMaster;
              statusMaster = state.statusMaster;
              branchMaster = state.branchMaster;
              var selectedDepartmentObj = departmentMaster!.firstWhere(
                (element) => element.idDepartment == selectedDepartment,
                orElse: () => departmentMaster![0], // Handle if not found
              );

              selectedDepartmentname = selectedDepartmentObj.department ?? "Unknown Department";
              var selectedEmployeeObj = employeeMaster!.firstWhere(
                (element) => element.idEmployee == selectedEmployee,
                orElse: () => employeeMaster![0], // Handle if not found
              );

              selectedEmployeenam ="${selectedEmployeeObj.firstName}${selectedEmployeeObj.middleName}${selectedEmployeeObj.lastName}"?? "Unknown Department";
                  setState(() {
                loading=false;
              });
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.white,
          backgroundColor: Colors.red,
          title: Text("Status Update"),
        ),
        body:loading ==true?Center(child: CircularProgressIndicator()):  info.isNotEmpty
                  ? SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 10,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(20),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Status",style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                                  DropdownButtonFormField<String>(
                                    value: selectedbranchname,
                                    hint: const Text('Status'),
                                    onChanged: (String? newValue) {
                                      
                                        selectedbranchname = newValue;
                                       // Update selectedbranchname when the value changes
    selectedbranchname = newValue;
    
    // Ensure that newValue is not null before entering the loop
    if (newValue != null) {
      for (int i = 0; i < statuslist.length; i++) {
        print("branchname inside.. $newValue ${statuslist[i].idStatus}");

        // Compare newValue with statuslist[i].idStatus, make sure types match
        if (newValue == statuslist[i].idStatus.toString()) {
          print("branchname matched: ${statuslist[i].status}");
          
          // Update _selectedStatusname with the matched status name
          _selectedStatusname = "${statuslist[i].status}";
          
          // Trigger a UI update
          setState(() {});
          break; // Break the loop once a match is found
        }
      }
    }

    // Debugging output
    print("branchname $selectedbranchname $_selectedStatusname");

    // Trigger a UI update
    setState(() {});
              
                 print("branchname $selectedbranchname $_selectedStatusname ");
                 setState(() {
                                      });
                                    },
                                    items: statuslist
                                        .map<DropdownMenuItem<String>>(
                                            (MasterData value) {
                                      return DropdownMenuItem<String>(
                                        value: value.idStatus.toString(),
                                        child: Text(value.status!),
                                      );
                                    }).toList(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please select a Status';
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: selectedIssueType == null
                                              ? Color.fromARGB(
                                                  255, 180, 178, 178)
                                              : Colors.red,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: Colors.red),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 16.0),
                                  Text("Department",style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                                  GestureDetector(
                                    onTap: () { 
                                      _selectedStatusname=="Forward"?
                                      _showModalBottomSheet(context):ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Department can't change")));
                                      setState(() {
                                        filteredepartList.clear();
                                      });
                                    },
                                    child: Container( 
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 16),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: selectedDepartment == null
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
                                          Text(
                                            "$selectedDepartmentname",
                                            style: TextStyle(
                                              color: _selectedStatusname!="Forward"
                                                  ? Colors.grey
                                                  : Colors.black,
                                                  fontWeight: FontWeight.bold
                                            ),
                                          ),
                                          Icon(Icons.arrow_drop_down,color:_selectedStatusname!="Forward"
                                                  ? Colors.grey
                                                  : Colors.black ,),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 16.0),
                                  Text("Role",style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                                  DropdownButtonFormField<String>(
                                    value: selectedRole,
                                    hint: const Text('Select Role'),
                                    onChanged: _selectedStatusname =="Forward"
                                        ? (String? newValue) {
                                            setState(() {
                                              selectedRole = newValue;
                                            });
                                          }
                                        : null,
                                    items: roleMaster!
                                        .map<DropdownMenuItem<String>>(
                                            (RoleMaster value) {
                                      return DropdownMenuItem<String>(
                                        enabled: widget.isallowedit == 1 ||
                                                widget.val == 2
                                            ? true
                                            : false,
                                        value: value.idRole.toString(),
                                        child: Text(value.role!),
                                      );
                                    }).toList(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please select a role';
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: selectedRole == null
                                              ? Color.fromARGB(
                                                  255, 180, 178, 178)
                                              : Colors.red,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: Colors.red),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 16.0),
                                  Text("Employee Name",style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                                  GestureDetector(
                                    onTap: () { 
                                      _selectedStatusname=="Forward"?
                                      _showModalBottomSheet1(context):ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Employee can't change")));;
                                      setState(() {
                                        filtereempyList.clear();
                                      });
                                    },
                                    child: Container( 
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 16),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: selectedEmployee == null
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
                                            child: Text("$selectedEmployeenam",
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                color: _selectedStatusname!="Forward"
                                                  ? Colors.grey
                                                  : Colors.black,
                                                    fontWeight: FontWeight.bold
                                              ),
                                            ),
                                          ),
                                          Icon(Icons.arrow_drop_down,color: _selectedStatusname!="Forward"
                                                  ? Colors.grey
                                                  : Colors.black,),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 16.0),
                                  Text("Remark",style: TextStyle(
                                              color: 
                                                 Colors.red,
                                                  fontWeight: FontWeight.bold
                                            ),),
                                            SizedBox(height: 2,),
                                  DropdownButtonFormField<String>(
                                    value: selectedPriority,
                                    hint: const Text('Select Remarks'),
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        selectedPriority = newValue;
                                        newValue != "Others"
                                            ? remarks = TextEditingController(
                                                text: newValue)
                                            : remarks =
                                                TextEditingController(text: "");
                                        print(" ");
                                      });
                                    },
                                    items: remarkss!
                                        .map<DropdownMenuItem<String>>((value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(
                                          value,
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      );
                                    }).toList(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please select a remark';
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: selectedPriority == null
                                              ? Color.fromARGB(
                                                  255, 180, 178, 178)
                                              : Colors.red,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: Colors.red),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 16.0),
                                  TextFormField(
                                    controller: remarks,
                                    readOnly: selectedPriority == "Others"
                                        ? false
                                        : true,
                                    decoration: InputDecoration(
                                      labelText: 'Remarks',
                                      border: OutlineInputBorder(),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: remarks == null
                                              ? Color.fromARGB(
                                                  255, 180, 178, 178)
                                              : Colors.red,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: Colors.red),
                                      ),
                                    ),
                                    maxLines: 3,
                                    onChanged: (value) {
                                      remarks =
                                          TextEditingController(text: value);
                                    },
                                  ),
                                  SizedBox(height: 16.0),
                                  Row(
                                    children: [
                                      ElevatedButton(
                                        onPressed: _pickImages,
                                        child: const Text('Choose File'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.grey[200],
                                          foregroundColor: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 16.0),
                                  TextField(
                                    enabled: false,
                                    readOnly: true,
                                    controller: imagename,
                                    decoration: InputDecoration(
                                      labelText: 'FileName',
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                  SizedBox(height: 16.0),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      ElevatedButton(
                                        onPressed: () async {
                                          int departmentId =
                                              selectedDepartment != null
                                                  ? int.parse(
                                                      selectedDepartment!)
                                                  : 0;
                                          int roleId = selectedRole != null
                                              ? int.parse(selectedRole!)
                                              : 0;
                                          int employer =
                                              selectedEmployee != null
                                                  ? int.parse(selectedEmployee!)
                                                  : 0;
                                          int statid = selectedbranchname !=
                                                  null
                                              ? int.parse(selectedbranchname!)
                                              : 0;
                                          print(
                                              "${widget.cmpid},,,,,${remarks.text},,$statid..$employer, $roleId, $departmentId");

                                          List<Fileupload> fileList =
                                              images.map((file) {
                                            final bytes =
                                                file.readAsBytesSync();
                                            final base64data =
                                                base64Encode(bytes);
                                            final filename =
                                                file.path.split('/').last;
                                            final filetype =
                                                file.path.split('.').last;
                                            return Fileupload(
                                                filename: filename,
                                                base64: base64data,
                                                filetype: filetype);
                                          }).toList();

                                          DateTime now = DateTime.now();
                                          submit = true;
                                          setState(() {});
                                          if (statid != 0 &&
                                              remarks.text.isNotEmpty) {
                                            final response =
                                                await postraiseticket(
                                              idTicket: widget.ticketid!,
                                              idrole: roleId,
                                              idstatus: statid,
                                              remark: remarks.text,
                                              timedate: DateFormat(
                                                      "yyyy-MM-dd'T'HH:mm:ss")
                                                  .format(now),
                                              idDepartment: departmentId,
                                              idEmployee: employer,
                                              idcompany: widget.cmpid!,
                                              fileList: fileList,
                                            );

                                            if (response == "Success") {
                                              submit = false;
                                              setState(() {});
                                              print('Form Submitted');
                                            } else {
                                              setState(() {
                                                submit = false;
                                              });
                                            }
                                          
                                          } else {
                                            submit = false;
                                            setState(() {});
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(SnackBar(
                                                    content: Text(
                                                        "Please fill the fields")));
                                          }
                                        },
                                        child: submit == false
                                            ? const Text('Submit',
                                                style: TextStyle(
                                                    color: Colors.white))
                                            : SpinKitThreeBounce(
                                                color: Colors.white,
                                                size: 12.0),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                          foregroundColor: Colors.white,
                                        ),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          remarks.clear();
                                          imagename.clear();
                                          images.clear();
                                          selectedbranchname = "";
                                        },
                                        child: Text('Clear'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.grey,
                                          foregroundColor: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20.0),
                            if (images.isNotEmpty)
                              Wrap(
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
                            else
                              Text('No images selected'),
                          ],
                        ),
                      ),
                    ):Center(child: Text('Failed to load data')),
        //     } else if (state is RaiseBlocFailure) {
        //       return 
        //     } else {
        //       return Container();
        //     }
        //   },
        // ),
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

  Future<String> postraiseticket({
    required List<Fileupload> fileList,
    required int idTicket,
    required int idDepartment,
    required int idEmployee,
    required int idcompany,
    required int idrole,
    required int idstatus,
    required String remark,
    required String timedate,
  }) async {
    List<Map<String, dynamic>> files =
        fileList.map((file) => file.toJson()).toList();
    print(
        "emp ${info[0]["empid"]} $idTicket,$idcompany,$idDepartment,$idrole,$idEmployee,$idstatus");
    int id = info[0]["idBranch"];
    int empid = info[0]["empid"];
    Map data = {
      "TranDate": null,
      "idTicket": idTicket,
      "SlNo": 0,
      "idIssueType": 0,
      "idCompany": idcompany,
      "idPriority": 0,
      "idDepartment": idDepartment,
      "TATinHours": 0,
      "idIssue": 0,
      "idRole": idrole,
      "idEmployee": idEmployee,
      "IsAllowedForEditAssign": false,
      "IsAllowedForEditTAT": false,
      "IsAutoEscalateToNextLevelAfterTAT": false,
      "idEscalationMatrix": 0,
      "IssueType": null,
      "idStatus": idstatus,
      "AlertMsg": null,
      "Issue": null,
      "Others": null,
      "Department": null,
      "Employee": null,
      "Priority": null,
      "Remarks": remark,
      "TargetDateTime": timedate,
      "file": null,
      "fileContent": null,
      "fileName": null,
      "Extention": null,
      "Action": 4,
      "CreatedBy": empid,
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
              onConfirmBtnTap: () {
                setState(() {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                });
              });
          // Process dataTable1
          return "Success";
        } else {
          CoolAlert.show(
              context: context,
              type: CoolAlertType.error,
              autoCloseDuration: Duration(seconds: 10),
              animType: CoolAlertAnimType.slideInDown,
              text: "${nestedData['dataTable1'][0]["statusMsg"]}");
          return "Failed";
        }
      } else {
        CoolAlert.show(
          context: context,
          type: CoolAlertType.error,
          autoCloseDuration: Duration(seconds: 5),
          animType: CoolAlertAnimType.slideInDown,
          text: "Your ticket raise failed!",
        );
        return "failed";
      }
    } else {
      CoolAlert.show(
        context: context,
        type: CoolAlertType.error,
        autoCloseDuration: Duration(seconds: 5),
        animType: CoolAlertAnimType.slideInDown,
        text: "Your ticket raise failed!",
      );
      return "failed";
    }
  }

  void _showModalBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return  StatefulBuilder(
          builder: (context,stater) {
            return SingleChildScrollView(
                  child: Container(
                    height: MediaQuery.of(context).size.height/1.5,
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(top:8.0,bottom: 8.0,left:15,right: 15),
                          child: TextField(
                            decoration: InputDecoration(
                              labelText: 'Search Department',
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (value) {
                              stater(() {
                                filteredepartList =
                                    departmentMaster!.where((department) {
                                  return department.department!
                                      .toLowerCase()
                                      .contains(value.toLowerCase());
                                }).toList();
                              });
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: MediaQuery.sizeOf(context).height/2,
                            child: filteredepartList.isNotEmpty
                                ? ListView.builder(
                                    itemCount: filteredepartList.length,
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                         onTap: () {
                                            selectedDepartment = filteredepartList[index]
                                                .idDepartment
                                                .toString();
                                            selectedDepartmentname =
                                                filteredepartList[index]
                                                    .department
                                                    .toString();
                                            setState(() {
                                              print(
                                                  "dataaa $selectedDepartment ,$selectedDepartmentname");
                                            });
                                            Navigator.pop(
                                                context); // Close the bottom sheet
                                          },
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SizedBox(
                                            child: Text(
                                              filteredepartList[index].department!,
                                              style: TextStyle(fontSize: 14),
                                            ),
                                           
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                : ListView.separated(
                                    itemCount: departmentMaster!.length,
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                        onTap: () {
                                            setState(() {
                                              selectedDepartment =
                                                  departmentMaster![index]
                                                      .idDepartment
                                                      .toString();
                                              selectedDepartmentname =
                                                  departmentMaster![index]
                                                      .department
                                                      .toString();
                                            });
                                            print(
                                                "dataaalist $selectedDepartment ,$selectedDepartmentname");
                                            Navigator.pop(
                                                context); // Close the bottom sheet
                                          },
                                       
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SizedBox(
                                            child: Text(
                                                departmentMaster![index].department!,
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
                    height:  MediaQuery.of(context).size.height/1.3,
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(top:8.0,bottom: 8.0,left:15,right: 15),
                          child: TextField(
                            decoration: InputDecoration(
                              labelText: 'Search Employee',
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (value) {
                              stater(() {
                               final lowerCaseQuery = value.toLowerCase();
                              filtereempyList = employeeMaster!.where((employee) {
        final empf= employee.firstName!
            .toLowerCase()??"";
            final empm= employee.middleName!
            .toLowerCase()??"";
            final empl= employee.lastName!
            .toLowerCase()??"";
             return empf.contains(lowerCaseQuery) || empm.contains(lowerCaseQuery) || empl.contains(lowerCaseQuery);
      }).toList();
                              });
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: MediaQuery.sizeOf(context).height/1.8,
                            child: filtereempyList.isNotEmpty
                                ? ListView.builder(
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: filtereempyList.length,
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                         onTap: () {
                                            selectedEmployee = filtereempyList[index]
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
                                : ListView.separated(
                                  physics: NeverScrollableScrollPhysics(),
                                    itemCount: employeeMaster!.length,
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                        onTap: () {
                                            selectedEmployee = employeeMaster![index]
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
  }
 
}
