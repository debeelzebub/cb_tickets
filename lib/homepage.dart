import 'dart:convert';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:image/image.dart' as img;
import 'package:flutter/material.dart';
import 'package:cb_ticket/api/db.dart';
import 'package:cb_ticket/bloc/loginbloc/bloc/login_bloc.dart';
import 'package:cb_ticket/bloc/myticketbloc/bloc/myticketbloc_bloc.dart';
import 'package:cb_ticket/login.dart';
import 'package:cb_ticket/myticket.dart';
import 'package:cb_ticket/passwordreset.dart';
import 'package:cb_ticket/raiseticket.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:colorize_text_avatar/colorize_text_avatar.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:upgrader/upgrader.dart';

class DashboardPage extends StatefulWidget {
  final String? usercode;
  DashboardPage({Key? key, this.usercode}) : super(key: key);
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  List<Map<String, dynamic>> info = [];
  int status = 0;
  int id = 0;
  File? _imgFile;
  XFile? image;
  String? _selectedStatus;
  final picker = ImagePicker();
  SharedPreferences? pref;
  int? userlevel=0;
  bool statusloading =false;
  @override
  void initState() {
    _fetchDataFromDB();
    setupInteractedMessage(context);
    super.initState();
  }
    void onDidReceiveNotificationResponse(
      NotificationResponse notificationResponse) async {
    final String? payload = notificationResponse.payload;
  }

  Future<void> setupInteractedMessage(BuildContext context) async {
    print("notification dictssssssssssss");
    final FlutterLocalNotificationsPlugin flutterlocalnotificationplugins =
        FlutterLocalNotificationsPlugin();

    const AndroidInitializationSettings androidinitializationsettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings darwinInitializationSettings =
        DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
        InitializationSettings(
            android: androidinitializationsettings,
            iOS: darwinInitializationSettings);

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'messages', 'Messages',
        description: "This is for flutter firebase",
        importance: Importance.max,playSound: true,enableVibration: true,ledColor:Colors.red);

    flutterlocalnotificationplugins.initialize(

      initializationSettings,
      onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
    );
// if(Platform.isAndroid ||Platform.isWindows){
//    print("notification dict");
FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  print('Got a message while in the foreground!');
  print('Message data: ${message}');

  if (message.notification != null) {
    print('Message also contained a notification: ${message.notification!.body}');
  }
   _showNotification(message);
});

    FirebaseMessaging.onMessageOpenedApp.listen((message) async {
      print('Message opened while the app was in the background: $message');
    });
  FirebaseMessaging.instance
          .getInitialMessage()
          .then((RemoteMessage? message) async {
            print('Message opened while the app was in the closed: $message');
          });
  }
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
Future<void> _showNotification(RemoteMessage message) async {
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails('your_channel_id', 'your_channel_name',
        importance: Importance.max, priority: Priority.high, showWhen: false);
  const NotificationDetails platformChannelSpecifics =
    NotificationDetails(android: androidPlatformChannelSpecifics);
  await flutterLocalNotificationsPlugin.show(
    0, // Notification ID
    message.notification!.title, // Notification title
    message.notification!.body, // Notification body
    platformChannelSpecifics,
    payload: 'Item x', // You can pass a payload if needed
  );
}


  void _fetchDataFromDB() async {
    final data = await SQlHelper.readData(id: 1);
    info = data;
    print("....${info[0]["empname"]} ${info[0]["photo"]}");
    pref = await SharedPreferences.getInstance();
    status = pref!.getInt("status") ?? 0;
    userlevel = pref!.getInt("userlevel")??1;
    id = pref!.getInt("${widget.usercode}") ?? 0;
    int empid=info[0]["empid"];
    int cid= info[0]["cid"];
    print("gfcg $id");
    context.read<LoginBloc>().add(Dashboardview(createdby: empid, cmpanyid: cid));
    setState(() {});
  }
  Future<bool> _showLogoutConfirmationDialog(BuildContext context) async {
  return await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("Logout"),
      content: Text("Are you sure you want to logout?"),
      backgroundColor: Colors.white,
      actions: <Widget>[
        ElevatedButton(
          child: Text("Cancel", style: TextStyle(color: Colors.white)),
          onPressed: () => Navigator.of(context).pop(false),
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(Colors.red),
          ),
        ),
        ElevatedButton(
          child: Text("Logout", style: TextStyle(color: Colors.white)),
          onPressed: () => Navigator.of(context).pop(true),
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(Colors.red),
          ),
        ),
      ],
    ),
  ) ?? false;
}
 
  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      child: PopScope(
         canPop: true,
         onPopInvoked: (didpop) async {
              bool shouldLogout = await _showLogoutConfirmationDialog(context);
          if (shouldLogout) {
            SQlHelper.deletedb();
                    pref = await SharedPreferences.getInstance();
                    await pref!.clear();
            Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => MyLogin()),
                        (route) => false); // Pop the current route
          } else {
            return Future.value(false);
          }
         },
        child: Scaffold(
          appBar: AppBar(
            foregroundColor: Colors.white,
            backgroundColor: Colors.red,
            title: Text('Centreal Ticket Management',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold)),
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.red,
                  ),
                  accountName: Text(info.isNotEmpty ? info[0]["empname"] : "Admin"),
                  accountEmail:
                      Text(info.isNotEmpty ? info[0]["branchName"] : "branch"),
                  currentAccountPicture:info.isNotEmpty ?info[0]["photo"] == null||info[0]["photo"] == ""? CircleAvatar(
                    backgroundColor: Colors.white,
                    child: TextAvatar(
                      fontSize: 29,
                      numberLetters: 1,
                      text: info.isNotEmpty ? "${info[0]["empname"]}" : "S",
                      size: 55,
                      backgroundColor: Colors.white,
                      shape: Shape.Circular,
                      textColor: Colors.white,
                    ),
                  ):CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage: MemoryImage(base64Decode(info[0]["photo"]),
                    
                  )
                ):CircleAvatar(
                    backgroundColor: Colors.white,
                    
                  )
                ),
                Padding(
                  padding: const EdgeInsets.only(left:8.0,right: 8),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Color.fromARGB(96, 141, 140, 140),width: 1),
                      color: status == 1? Color.fromARGB(148, 32, 116, 35):Colors.red,
                      boxShadow: [
                  
                      BoxShadow(
                        color: Color.fromARGB(68, 196, 195, 195),
                        offset: Offset(2,2)
                      ) 
                      ]
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.open_in_new,color: Colors.white,),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Status',style: TextStyle(color: Colors.white)),
                          Text(status == 1 ? "Open" : "Close",style: TextStyle(color: Colors.white),),
                        ],
                      ),
                      onTap: () async {
                          statusloading=false;
                       Navigator.of(context).pop(true);
                       setState(() {
                         
                       });
                         await Future.delayed(Duration(milliseconds: 300));
                        showDialog(
                          context: context,
                          builder: (BuildContext cntx) {
                            return AlertDialog(
                              title: Text('Branch Status'),
                              content: StatefulBuilder(
                                builder: (BuildContext context, StateSetter setState) {
                                  return Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      DropdownButtonFormField<String>(
                                        value: _selectedStatus,
                                        onChanged: (newValue) {
                                          setState(() {
                                            _selectedStatus = newValue;
                                          });
                                        },
                                        items: <String>[
                                          'Open',
                                          'Close'
                                        ].map<DropdownMenuItem<String>>((String value) {
                                          return DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value),
                                          );
                                        }).toList(),
                                        decoration: InputDecoration(
                                          labelText: 'Status',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                      SizedBox(height: 16.0),
                                      Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: <Widget>[
                                              Text('Pick Image:'),
                                              IconButton(
                                                icon: Icon(Icons.camera_alt),
                                                onPressed: () async {
                                                  final XFile? pickedImage =
                                                      await picker.pickImage(
                                                    source: ImageSource.camera,
                                                  );
                                                  if (pickedImage != null) {
                                                    setState(() {
                                                      _imgFile = File(pickedImage.path);
                                                    });
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 16.0),
                                          _imgFile != null
                                              ? Image.file(_imgFile!)
                                              : Text("Image not clicked"),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              ),
                              actions: <Widget>[
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text('Cancel'),
                                ),
                                ElevatedButton(
                                  onPressed: () async {
                                     setState(() {
                                        statusloading = true; // Set loading state
                                      });
                                    
                                    if (_imgFile != null && _selectedStatus != null) {
                                       statusloading=true;
                                      int statuvalue =  _selectedStatus == "Open" ? 1 : 0;
                                      print("$_selectedStatus,$statuvalue,$statusloading");
                                      final bytes = _imgFile!.readAsBytesSync();
                                      final base64data = base64Encode(bytes);
                                      final response = await poststatus(
                                        image: base64data,
                                        status:statuvalue,
                                      );
                                      print("response: $response");
                                      // if (response == "Success") {
                                     
                                      Navigator.of(context).pop();
                                      setState(() {
                                        status = _selectedStatus == "Open" ? 1 : 0;
                                        _imgFile = null;
                                      });
                            
                                      // }
                                      // else {
                                      //   Navigator.of(context).pop();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text("Status change")),
                                      );
                                      // }
                                    }else{
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text("Some Details Missing")),
                                      );
                                    }
                                  },
                                  child: Text('Submit')
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.dashboard),
                  title: Text('Dashboard Home'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              DashboardPage(usercode: widget.usercode)),
                      (route) => false,
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.wysiwyg_rounded),
                  title: const Text('Raise Ticket'),
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => RaiseTicketForm()));
                  },
                ),
                ListTile(
                  leading: Icon(Icons.view_list_outlined),
                  title: Text('My Tickets'),
                  onTap: () {
                    int cid = info[0]["cid"];
                    int empid = info[0]["empid"];
                    context.read<MyTicketRaiseBlocBloc>().add(MyRaisedTicketEvent(
                        companyid: cid, createdby: empid, actionid: 6));
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => MyTicket(title: "My Tickets",)));
                  },
                ),
                ListTile(
                  leading: Icon(Icons.diamond),
                  title: Text('Tickets Inbox'),
                  onTap: () {
                    int cid = info[0]["cid"];
                    int empid = info[0]["empid"];
                    context.read<MyTicketRaiseBlocBloc>().add(MyRaisedTicketEvent(
                        companyid: cid, createdby: empid, actionid: 2));
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MyTicket(
                                  myself: false,
                                  val: 1,
                                  title: "Tickets Inbox",
                                )));
                  },
                ),
             userlevel! < 3 ?  ListTile(
                  leading: Icon(Icons.group),
                  title: Text('Team Tickets'),
                  onTap: () {
                    int cid = info[0]["cid"];
                    int empid = info[0]["empid"];
                    context.read<MyTicketRaiseBlocBloc>().add(MyRaisedTicketEvent(
                          companyid: cid,
                          createdby: empid,
                          actionid: 7,
                        ));
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MyTicket(
                                  myself: false,
                                  val: 2,
                                  title: "Team Tickets",
                                )));
                  },
                ):SizedBox(),
                ListTile(
                  leading: Icon(Icons.view_list_outlined),
                  title: Text('Overdue Tickets'),
                  onTap: () {
                    int cid = info[0]["cid"];
                    int empid = info[0]["empid"];
                    context.read<MyTicketRaiseBlocBloc>().add(MyRaisedTicketEvent(
                        companyid: cid, createdby: empid, actionid: 8));
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => MyTicket(title: "Overdue Tickets",)));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.password),
                  title: const Text('Change Password'),
                  onTap: () {
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>PasswordResetPage()));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Logout'),
                  onTap: () async {
                    bool shouldLogout = await _showLogoutConfirmationDialog(context);
                     if (shouldLogout) {
                       SQlHelper.deletedb();
                    pref = await SharedPreferences.getInstance();
                    await pref!.clear();
            Navigator.pushAndRemoveUntil(
              
                        context,
                        MaterialPageRoute(builder: (context) => MyLogin()),
                        (route) => false); // Pop the current route
          } 
                   
                  },
                ),
              ],
            ),
          ),
          body: BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              if(state is DashLoading){
                return SingleChildScrollView(
                  child: Container(
                  height: MediaQuery.of(context).size.height,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text(
                          'Dashboard Overview',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 16),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 2,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GridView.count(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10.0,
                              mainAxisSpacing: 10.0,
                              children: [
                                OverviewCard(
                                    title: 'Total Tickets',
                                    count: '99',
                                    color: Colors.blue),
                                OverviewCard(
                                    title: 'Open Tickets',
                                    count: '65',
                                    color: Colors.green),
                                OverviewCard(
                                    title: 'Closed Tickets',
                                    count: '34',
                                    color: Colors.orange),
                                OverviewCard(
                                    title: 'OverdueTickets',
                                    count: '3',
                                    color: Colors.red),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 32),
                        // Expanded(
                        //   child: ListView(
                        //     children: [
                        //       TicketRow(ticketNo: '#10004', subject: 'Issue with login', status: 'Open', priority: 'High', assignee: 'Sanal Das T', dueDate: '2024-07-10'),
                        //       TicketRow(ticketNo: '#10018', subject: 'Issue with login', status: 'Open', priority: 'High', assignee: 'Dinan V P', dueDate: '2024-07-08'),
                        //       TicketRow(ticketNo: '#10035', subject: 'Issue with login', status: 'Open', priority: 'High', assignee: 'Amal P', dueDate: '2024-07-08'),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                              ),
                );
           
              }
              if(state is DashSuccess){
                print(state.dashdata!.length);
                return  SingleChildScrollView(
                  child: Container(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Center(
                          child: Text(
                            'Dashboard Overview',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(height: 16),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 2,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GridView.count(
                              physics: NeverScrollableScrollPhysics(),
                              crossAxisCount: 2,
                              crossAxisSpacing: 10.0,
                              mainAxisSpacing: 10.0,
                              children: [
                                OverviewCard(
                                    title: 'Total Tickets',
                                  count: '${state.dashdata![0].totalTickets}',
                                    color: Colors.blue),
                                GestureDetector(
                                  onTap: (){
                                    int cid = info[0]["cid"];
                    int empid = info[0]["empid"];
                                    context.read<MyTicketRaiseBlocBloc>().add(MyRaisedTicketEvent(
                        companyid: cid, createdby: empid, actionid: 2));
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MyTicket(
                                  myself: false,
                                  val: 1,
                                )));
                                  },
                                  child: OverviewCard(
                                      title: 'Open Tickets',
                                      count: '${state.dashdata![0].openTickets}',
                                      color: Colors.green),
                                ),
                                GestureDetector(
                                  onTap: (){
                                    int cid = info[0]["cid"];
                    int empid = info[0]["empid"];
                                    context.read<MyTicketRaiseBlocBloc>().add(MyRaisedTicketEvent(
                        companyid: cid, createdby: empid, actionid: 2));
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MyTicket(
                                  myself: false,
                                  val: 1,
                                  page: 1,
                                )));
                                  },
                                  child: OverviewCard(
                                      title: 'OnProgress\nTickets',
                                      count: '${state.dashdata![0].inProgressTickets}',
                                      color: Colors.orange),
                                ),
                                GestureDetector(
                                  onTap: (){
                                    int cid = info[0]["cid"];
                    int empid = info[0]["empid"];
                                    context.read<MyTicketRaiseBlocBloc>().add(MyRaisedTicketEvent(
                        companyid: cid, createdby: empid, actionid: 2));
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MyTicket(
                                  myself: false,
                                  val:1,
                                  page:2,
                                )));
                                  },
                                  child: OverviewCard(
                                      title: 'Completed\nTickets',
                                      count: '${state.dashdata![0].completedTickets}',
                                      color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                        ),
                   userlevel! < 3?Text("Department-Summary",style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),):SizedBox(),
                    userlevel! < 3?Divider():SizedBox(),
                        SizedBox(height:10,),
                  userlevel! < 3?      ListView.separated(
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          separatorBuilder: (context, index) {
                            return SizedBox(height: 10,);
                          },
                          itemCount: state.dashdata2!.length,
                         itemBuilder: (context, index) {
                           double myDouble = state.dashdata2![index].closedPercentage.toDouble(); 
                           return Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.stacked_bar_chart_outlined,color: Colors.green,),
                                        SizedBox(width: 5,),
                                        Text(state.dashdata2![index].department,style: TextStyle(color: Color.fromARGB(255, 3, 80, 35),fontSize: 16),),
                                        
                                      ],
                                    ),
                                    GestureDetector(
                                      onTap: (){
                                        int cid = info[0]["cid"];
                    int empid = info[0]["empid"];
                    context.read<MyTicketRaiseBlocBloc>().add(MyDeptTicketEvent(
                        companyid: cid, createdby: empid,deptid:state.dashdata2![index].idDepartment , actionid:9));
                                        Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MyTicket(
                                  myself: false,
                                  val: 1,
                                  title: "${state.dashdata2![index].department}",
                                )));
                                      },
                                      child: Container(
                                        width: 50,
                                        height: 25,
                                        decoration: BoxDecoration(color: Colors.green,
                                        borderRadius: BorderRadius.circular(5),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color.fromARGB(94, 194, 185, 185),
                                            offset: Offset(0,2)
                                          )
                                        ]),
                                        child: Center(child: Text("View",style: TextStyle(color: Colors.white),)),
                                      ),
                                    )
                                  ],
                                ),
                                Divider(),
                                Row(
                                  children: [
                                    Text("Total Tickets",style: TextStyle(color: Colors.blue),),
                                    Text(" : "),
                                    Text(state.dashdata2![index].totalTickets.toString(),style: TextStyle(color: Colors.blue)),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text("Pending",style: TextStyle(color: Colors.red)),
                                    Text(" : "),
                                    Text(state.dashdata2![index].openTickets.toString(),style: TextStyle(color: Colors.red)),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text("Completed",style: TextStyle(color: Colors.green)),
                                    Text(" : "),
                                    Text(state.dashdata2![index].closedTickets.toString(),style: TextStyle(color: Colors.green)),
                                  ],
                                ),
                                SizedBox(height: 12,),
                                LinearPercentIndicator(
                    
                    lineHeight: 5,
                    percent: myDouble/100,
                    backgroundColor: Colors.grey,
                    progressColor: Colors.blue,
                    leading: Text("${state.dashdata2![index].closedPercentage}%"),
                  ),
                            ],),
                           );
                         },
                        ):SizedBox()
                      ],
                    ),
                  ),
                            ),
                );
              }
              if(state is DashFailure){
                return  SingleChildScrollView(
                  child: Container(
                  height: MediaQuery.of(context).size.height,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text(
                          'Dashboard Overview',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 16),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 2,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GridView.count(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10.0,
                              mainAxisSpacing: 10.0,
                              children: [
                                GestureDetector(
                                  onTap: (){
                                    
                                  },
                                  child: OverviewCard(
                                      title: 'Total Tickets',
                                      count: '99',
                                      color: Colors.blue),
                                ),
                                OverviewCard(
                                    title: 'Open Tickets',
                                    count: '65',
                                    color: Colors.green),
                                OverviewCard(
                                    title: 'Closed Tickets',
                                    count: '34',
                                    color: Colors.orange),
                                OverviewCard(
                                    title: 'OverdueTickets',
                                    count: '3',
                                    color: Colors.red),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 32),
                        // Text(
                        //   'Overdue Tickets',
                        //   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        // ),
                        SizedBox(height: 16),
                        // Expanded(
                        //   child: ListView(
                        //     children: [
                        //       TicketRow(ticketNo: '#10004', subject: 'Issue with login', status: 'Open', priority: 'High', assignee: 'Sanal Das T', dueDate: '2024-07-10'),
                        //       TicketRow(ticketNo: '#10018', subject: 'Issue with login', status: 'Open', priority: 'High', assignee: 'Dinan V P', dueDate: '2024-07-08'),
                        //       TicketRow(ticketNo: '#10035', subject: 'Issue with login', status: 'Open', priority: 'High', assignee: 'Amal P', dueDate: '2024-07-08'),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                              ),
                );
           
              }
              return Container(
                height: MediaQuery.of(context).size.height,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Dashboard Overview',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 16),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 2,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GridView.count(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10.0,
                            mainAxisSpacing: 10.0,
                            children: [
                              OverviewCard(
                                  title: 'Total Tickets',
                                  count: '99',
                                  color: Colors.blue),
                              OverviewCard(
                                  title: 'Open Tickets',
                                  count: '65',
                                  color: Colors.green),
                              OverviewCard(
                                  title: 'Closed Tickets',
                                  count: '34',
                                  color: Colors.orange),
                              OverviewCard(
                                  title: 'OverdueTickets',
                                  count: '3',
                                  color: Colors.red),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 32),
                      // Text(
                      //   'Overdue Tickets',
                      //   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      // ),
                      SizedBox(height: 16),
                      // Expanded(
                      //   child: ListView(
                      //     children: [
                      //       TicketRow(ticketNo: '#10004', subject: 'Issue with login', status: 'Open', priority: 'High', assignee: 'Sanal Das T', dueDate: '2024-07-10'),
                      //       TicketRow(ticketNo: '#10018', subject: 'Issue with login', status: 'Open', priority: 'High', assignee: 'Dinan V P', dueDate: '2024-07-08'),
                      //       TicketRow(ticketNo: '#10035', subject: 'Issue with login', status: 'Open', priority: 'High', assignee: 'Amal P', dueDate: '2024-07-08'),
                      //     ],
                      //   ),
                      // ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<String> poststatus({
    required String image,
    required int status,
  }) async {
   
    print("id ${info[0]["idBranch"]}");
    int id = info[0]["idBranch"];
    int cid = info[0]["cid"];
    Map data = {
      "Action": 1,
      "idCompany": cid,
      "CreatedBy": "1",
      "Image": image,
      "idBranch": id,
      "idBranchStatus": status
    };
    String body = json.encode(data);
    var url =
        Uri.parse('http://115.242.226.138:86 /api/LoginUser/DailyBranchStatus');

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
      pref!.setInt('status', status);
      return "Success";
    } else {
      return "failed";
    }
  }
}
  
class OverviewCard extends StatelessWidget {
  final String title;
  final String count;
  final Color color;

  OverviewCard({required this.title, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
          Text(
            count,
            style: TextStyle(
                color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class TicketRow extends StatelessWidget {
  final String ticketNo;
  final String subject;
  final String status;
  final String priority;
  final String assignee;
  final String dueDate;

  TicketRow({
    required this.ticketNo,
    required this.subject,
    required this.status,
    required this.priority,
    required this.assignee,
    required this.dueDate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(child: Text(ticketNo)),
          Expanded(child: Text(subject)),
          Expanded(child: Text(status)),
          Expanded(child: Text(priority)),
          Expanded(child: Text(assignee)),
          Expanded(child: Text(dueDate)),
        ],
      ),
    );
  }
}
