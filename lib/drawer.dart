// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class MyDrawer extends StatefulWidget {
//   final String name;
//   final String branch;
//   const MyDrawer({super.key});
//
//   @override
//   State<MyDrawer> createState() => _MyDrawerState();
// }
//
// class _MyDrawerState extends State<MyDrawer> {
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: <Widget>[
//           UserAccountsDrawerHeader(
//             decoration: BoxDecoration(
//               color: Colors.red,
//             ),
//             accountName: Text(info.isNotEmpty?info[0]["empname"]:"Admin"),
//             accountEmail: Text(info.isNotEmpty?info[0]["branchName"]:"branch"),
//             currentAccountPicture: CircleAvatar(
//               backgroundColor: Colors.white,
//               child: Text(
//                 "S",
//                 style: TextStyle(fontSize: 40.0),
//               ),
//             ),
//           ),
//           ListTile(
//             leading: const Icon(Icons.open_in_new),
//             title: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text('Status'),
//                 Text(status==1?"Open":"Close"),
//               ],
//             ),
//             onTap: () {
//               showDialog(
//                 context: context,
//                 builder: (BuildContext cntx) {
//                   return AlertDialog(
//                     title: Text('Branch Status'),
//                     content: StatefulBuilder(
//                       builder: (BuildContext context, StateSetter setState) {
//                         return Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: <Widget>[
//                             DropdownButtonFormField<String>(
//                               value: _selectedStatus,
//                               onChanged: (newValue) {
//                                 setState(() {
//                                   _selectedStatus = newValue;
//                                 });
//                               },
//                               items: <String>['Open', 'Close']
//                                   .map<DropdownMenuItem<String>>((String value) {
//                                 return DropdownMenuItem<String>(
//                                   value: value,
//                                   child: Text(value),
//                                 );
//                               }).toList(),
//                               decoration: InputDecoration(
//                                 labelText: 'Status',
//                                 border: OutlineInputBorder(),
//                               ),
//                             ),
//                             SizedBox(height: 16.0),
//                             Column(
//                               children: [
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: <Widget>[
//                                     Text('Pick Image:'),
//                                     IconButton(
//                                       icon: Icon(Icons.camera_alt),
//                                       onPressed: () async {
//                                         final XFile? pickedImage = await picker.pickImage(
//                                           source: ImageSource.camera,
//                                         );
//                                         if (pickedImage != null) {
//                                           setState(() {
//                                             _imgFile = File(pickedImage.path);
//                                           });
//                                         }
//                                       },
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(height: 16.0),
//                                 _imgFile != null
//                                     ? Image.file(_imgFile!)
//                                     : Text("Image not clicked"),
//                               ],
//                             ),
//                           ],
//                         );
//                       },
//                     ),
//                     actions: <Widget>[
//                       ElevatedButton(
//                         onPressed: () {
//                           Navigator.of(context).pop();
//                         },
//                         child: Text('Cancel'),
//                       ),
//                       ElevatedButton(
//                         onPressed: () async {
//                           if (_imgFile != null && _selectedStatus != null) {
//                             final bytes = _imgFile!.readAsBytesSync();
//                             final base64data = base64Encode(bytes);
//                             final response = await poststatus(
//                               image: base64data,
//                               status: _selectedStatus == "Open" ? 1 : 0,
//                             );
//                             print("response: $response");
//                             // if (response == "Success") {
//                             Navigator.of(context).pop();
//                             Navigator.of(context).pop();
//                             setState(() {
//                               status= _selectedStatus == "Open" ? 1 : 0;
//                               _imgFile = null;
//                             });
//
//                             // }
//                             // else {
//                             //   Navigator.of(context).pop();
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text("Status change")),
//                             );
//                             // }
//                           }
//                         },
//                         child: Text('Submit'),
//                       ),
//                     ],
//                   );
//                 },
//               ); },
//           ),
//           ListTile(
//             leading: Icon(Icons.dashboard),
//             title: Text('Dashboard Home'),
//             onTap: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context)=>DashboardPage(usercode: widget.usercode)));
//             },
//           ),
//           ListTile(
//             leading: Icon(Icons.warning),
//             title: Text('Overdue Tickets'),
//             onTap: () {
//               // Handle navigation
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.wysiwyg_rounded),
//             title: const Text('RaiseTicket'),
//             onTap: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context)=>RaiseTicketForm(usercode: widget.usercode)));
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.settings),
//             title: const Text('Settings'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.logout),
//             title: const Text('Logout'),
//             onTap: () async {
//               SQlHelper.deletedb();
//               pref = await SharedPreferences.getInstance();
//               await pref!.clear();
//               Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(builder: (context) => MyLogin()),
//                       (route) => false);
//             },
//           ),
//         ],
//       ),
//     ),;
//   }
// }
