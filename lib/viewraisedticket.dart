import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:cb_ticket/bloc/bloc/viewticket_bloc.dart';
import 'package:cb_ticket/bloc/raisedticketbloc/bloc/raise_bloc_bloc.dart';
import 'package:cb_ticket/model/ticketview.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cb_ticket/ticketchats.dart';
import 'package:cb_ticket/ticketstatusupdate.dart';

class ViewMyTicket extends StatefulWidget {
  final int? cid;
  final int? empid;
  final int val;
  const ViewMyTicket({super.key, this.cid, this.empid,required this.val});

  @override
  State<ViewMyTicket> createState() => _ViewMyTicketState();
}

class _ViewMyTicketState extends State<ViewMyTicket> {
  List<DataTable1>? table1 = [];
  List<DataTable2>? table2 = [];
  List<DataTable3>? table3 = [];
  int ticketid = 0;
  int deptid=0;
  int roleid=0;
  int emptid=0;
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          title: Text("Ticket Details"),
          actions: [
           Row(
              children: [
                GestureDetector(
                  onTap: () {
                    print(ticketid);
                    if(ticketid !=0){
                    context.read<RaiseBlocBloc>().add(StatusTicketEvent(
                        empid: widget.empid!,
                        cmpnyid: widget.cid!,
                        Ticketid: ticketid));
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => FormScreen(deptid: deptid,empid: emptid,roleid: roleid,cmpid: widget.cid,
                            ticketid:ticketid,myid: widget.empid,isallowedit: table1![0].isAllowForEdit,val: widget.val,)));
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User have no premission to access")));
                    }
                  },
                  child: Container(
                    height: 35,
                    width: 80,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: [BoxShadow(color: Colors.white)]),
                    child: Center(
                        child: Text(
                      "Update",
                      style: TextStyle(color: Colors.red),
                    )),
                  ),
                ),
                SizedBox(
                  width: 5,
                )
              ],
            )
          ]),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(167, 196, 193, 193),
        onPressed: () {
          if(table2 != null){
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => MyChats(
                    table2: table2,
                  )));
          }else{
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User have no premission to access")));
                  
          }
        },
        child: Icon(
          Icons.chat,
          color: Colors.red,
        ),
      ),
      body: BlocBuilder<ViewTicketRaiseBlocBloc, ViewTicketMyBlocState>(
        builder: (context, state) {
          if (state is ViewTicketRaiseBlocLoading) {
            return Center(
                child: CircularProgressIndicator(
              color: Colors.red,
            ));
          }
          if (state is ViewTicketRaiseBlocSuccess) {
            print("Successs....");
            if(state.myticket1![0].idTicket != null){
            ticketid = state.myticket1![0].idTicket!;
            deptid=state.myticket1![0].idDepartment!;
            emptid=state.myticket1![0].idEmployee!;
            roleid=state.myticket1![0].idRole!;
            }
            table2 = state.myticket2;
            table1 =state.myticket1??[];

            return SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(10),
                child:state.myticket1![0].status!=0? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TicketDetailRow(
                        icon: Icons.notifications,
                        label: "Issue",
                        value:state.myticket1!.isNotEmpty? state.myticket1![0].issue:""),
                    TicketDetailRow(
                        icon: Icons.thumb_up,
                        label: "Priority",
                        value:state.myticket1!.isNotEmpty? state.myticket1![0].priority:""),
                    TicketDetailRow(
                        icon: Icons.calendar_month,
                        label: "Issue Raised On",
                        value:state.myticket1!.isNotEmpty? state.myticket1![0].ticketDate.toString():""),
                    TicketDetailRow(
                        icon: Icons.calendar_month,
                        label: "Target Date",
                        value:state.myticket1!.isNotEmpty? state.myticket1![0].targetDate.toString():""),
                    TicketDetailRow(
                        icon: Icons.person,
                        label: "Issue Raised By",
                        value:state.myticket1!.isNotEmpty? state.myticket1![0].issueRaisedBy:""),
                    TicketDetailRow(
                        icon: Icons.business_outlined,
                        label: "Branch",
                        value:state.myticket1!.isNotEmpty? state.myticket1![0].branch:""),
                    TicketDetailRow(
                        icon: Icons.chat_bubble,
                        label: "Remarks",
                        value:state.myticket1!.isNotEmpty? state.myticket1![0].remarks:""),
                    SizedBox(
                      height: 15,
                    ),
                    Container(
                      width: w,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(boxShadow: [
                        BoxShadow(color: Color.fromARGB(48, 199, 198, 198))
                      ]),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ticket Document",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          Divider(),
                          Container(
                            width: w,
                            padding: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color: Color.fromARGB(104, 141, 140, 140)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Level/Status",
                                  style: TextStyle(color: Colors.black),
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                Text("File Name",
                                    style: TextStyle(color: Colors.black)),
                                SizedBox()
                              ],
                            ),
                          ),
                          Container(
                            width: w,
                            child: ListView.separated(
                              itemCount: state.myticket3!.length,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return ListTile(
                                  leading: Container(
                                    height: 30,
                                    width: 80,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(5),
                                        color:
                                            state.myticket3![index].status ==
                                                    "Open"
                                                ? const Color.fromARGB(
                                                    255, 3, 244, 204)
                                                : Color.fromARGB(
                                                    255, 236, 161, 22)),
                                    child: Center(
                                        child: Text(
                                      "${state.myticket3![index].status}",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 10),
                                    )),
                                  ),
                                  title: Text(
                                      "${state.myticket3![index].fileName}"),
                                  trailing: ElevatedButton(
                                      onPressed: () {
                                        // Example base64 encoded string
                                        Uint8List image = base64.decode(state
                                                .myticket3![index].document ??
                                            "");
                                        print(image);
                                        showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return Container(
                                                height: h / 1,
                                                child: AlertDialog(
                                                  surfaceTintColor:
                                                      Colors.white,
                                                  title:
                                                      Text("Ticket Details"),
                                                  content:
                                                      Image.memory(image),
                                                  actions: [
                                                    ElevatedButton(
                                                        onPressed: () {
                                                          Navigator.pop(
                                                              context);
                                                        },
                                                        child: Text("Close"))
                                                  ],
                                                ),
                                              );
                                            });
                                      },
                                      style: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                                  Color.fromARGB(
                                                      160, 51, 80, 207))),
                                      child: Text(
                                        "View",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                );
                              },
                              separatorBuilder: (context, index) {
                                return Divider();
                              },
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ):Container(
            height: MediaQuery.of(context).size.height,
            padding: EdgeInsets.only(top: 200),
            alignment: Alignment.center,
            child: Column(
              children: [
                Container(
                  
                  child: Text("${state.myticket1![0].statusmsg}"),
                )
              ],
            ),
          ),
              ),
            );
          }
          return Container(
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      child: Text("No TIckets"),
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

class TicketDetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;

  TicketDetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                  color: Colors.black, borderRadius: BorderRadius.circular(5)),
              child: Icon(
                icon,
                color: Colors.white, // Use your theme color here
                size: 24,
              ),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  softWrap: true,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                    width: 250,
                    child: Text(
                      value!,
                      softWrap: true,
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
