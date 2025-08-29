import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:cb_ticket/api/db.dart';
import 'package:cb_ticket/bloc/bloc/viewticket_bloc.dart';
import 'package:cb_ticket/model/mytickets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cb_ticket/viewraisedticket.dart';

class MyExpansionTile extends StatefulWidget {
  final List<Ticket>? ticket;
  final bool self;
  final int val;

  const MyExpansionTile({super.key, this.ticket, required this.self, required this.val});

  @override
  State<MyExpansionTile> createState() => _MyExpansionTileState();
}

class _MyExpansionTileState extends State<MyExpansionTile> {
  List<Ticket>? filteredTickets;
  String searchText = "";

  @override
  void initState() {
    super.initState();
    filteredTickets = widget.ticket;
  }

  void filterTickets(String query) {
    final lowerCaseQuery = query.toLowerCase();
    setState(() {
      filteredTickets = widget.ticket?.where((ticket) {
        final ticketNumber = ticket.ticketNumber?.toLowerCase() ?? "";
        final issue = ticket.issue?.toLowerCase() ?? "";
        return ticketNumber.contains(lowerCaseQuery) || issue.contains(lowerCaseQuery);
      }).toList();
      searchText = query;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search by Ticket ID or Issue Name',
              prefixIcon: Icon(Icons.search, color: Colors.red),
              enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: const Color.fromARGB(71, 158, 158, 158))),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color.fromARGB(199, 240, 113, 104))
                
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                
              ),
            ),
            onChanged: filterTickets,
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            child:filteredTickets!.isNotEmpty?  ListView.separated(
              itemCount: filteredTickets?.length ?? 0,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final currentTicket = filteredTickets![index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Color.fromARGB(160, 236, 147, 141), // Red border
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(255, 83, 81, 81).withOpacity(0.1),
                        blurRadius: 5,
                        spreadRadius: 1,
                        offset: Offset(0, 3),
                      )
                    ],
                  ),
                  child: ExpansionTile(

                    collapsedShape: BeveledRectangleBorder(side: BorderSide.none),
                    shape: BeveledRectangleBorder(side: BorderSide.none),
                    collapsedBackgroundColor: Colors.white,
                    iconColor: Colors.red,
                    childrenPadding: const EdgeInsets.all(10),
                    title: Text(
                      currentTicket.issue ?? "",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black, // Black text
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentTicket.ticketNumber ?? "",
                            style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.red), // Red text
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const Icon(Icons.date_range, size: 14, color: Colors.red),
                              const SizedBox(width: 5),
                              Text(
                                "Ticket Date: ${currentTicket.ticketDate}",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    children: [
                      const Divider(color: Colors.red), // Red divider
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          children: [
                            const Icon(Icons.person, size: 14, color: Colors.red),
                            const SizedBox(width: 5),
                            Text(
                              "Assigned To: ${currentTicket.assignedEmployee}",
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!widget.self)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            children: [
                              const Icon(Icons.person_4, size: 14, color: Colors.red),
                              const SizedBox(width: 5),
                              Text(
                                "Issue Raised By: ${currentTicket.issueRaisedBy}",
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          children: [
                            const Icon(Icons.priority_high, size: 14, color: Colors.red),
                            const SizedBox(width: 5),
                            Text(
                              "Priority: ${currentTicket.priority}",
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          children: [
                            const Icon(Icons.access_time, size: 14, color: Colors.red),
                            const SizedBox(width: 5),
                            Text(
                              "Target Date: ${currentTicket.targetDate}",
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () async {
                                final data = await SQlHelper.readData(id: 1);
                                List<Map<String, dynamic>> info = data;
                                print("....${info[0]["empname"]}");
                                int cid = info[0]["cid"];
                                int empid = info[0]["empid"];
                
                                context.read<ViewTicketRaiseBlocBloc>().add(ViewRaisedTicketEvent(
                                    companyid: cid,
                                    createdby: empid,
                                    encrptid: currentTicket.idTicketEncrypted));
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ViewMyTicket(
                                      cid: cid,
                                      empid: empid,
                                      val: widget.val,
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 25, 211, 180),
                                    borderRadius: BorderRadius.circular(5)),
                                height: 40,
                                width: 100,
                                child: Center(
                                  child: Text(
                                    "View",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ):Center(child: Text("No Ticket Found",style:TextStyle(color: Colors.red),),)
          ),
        ),
      ],
    );
  }
}
