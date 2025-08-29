import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cb_ticket/api/db.dart';
import 'package:cb_ticket/bloc/myticketbloc/bloc/myticketbloc_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cb_ticket/expansiontile.dart';
import 'package:cb_ticket/model/mytickets.dart';

class MyTicket extends StatefulWidget {
  final bool myself;
  final int val;
  final int page;
  final String? title;
  const MyTicket({super.key,this.myself=true,this.val=0,this.page=0,this.title=""});

  @override
  State<MyTicket> createState() => _MyTicketState();
}

class _MyTicketState extends State<MyTicket> with TickerProviderStateMixin {
  TabController? _controller;
  List<Ticket>? myticket1 = [];
  List<Ticket>? myticket2 = [];
  List<Ticket>? myticket3 = [];
  List<Map<String, dynamic>> info = [];
  bool load=true;
  @override
  void initState() {
    super.initState();
      _controller ??= TabController(length: 3, vsync: this,initialIndex:widget.page);
    _fetchDataFromDB();
  }

  Future<void> _fetchDataFromDB() async {
    final data = await SQlHelper.readData(id: 1);
    info = data;
    print("....${info[0]["empname"]}");
    int cid = info[0]["cid"];
    int empid = info[0]["empid"];
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MyTicketRaiseBlocBloc, TicketMyBlocState>(
      listener: (context, state) {
        if (state is MyTicketRaiseBlocLoading) {
          print("Loading...");
          load=true;
          setState(() {
            
          });
        }
        if (state is MyTicketRaiseBlocSuccess) {
          // print("Success: ${state.myticket1?[0].idTicket}");
          myticket1 = state.myticket1??[];
          myticket2 = state.myticket2??[];
          myticket3 = state.myticket3??[];
        load=false;
          setState(() {});
        } else if (state is MyTicketRaiseBlocFailure) {
          // Handle error state
          print("Error: ${state.error}");
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          foregroundColor: Colors.red,
          title:  Text(widget.title??""),
          backgroundColor: Colors.white,
          bottom: _controller != null
              ? TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Colors.white,
                  indicator: BoxDecoration(color: Colors.red),
                  unselectedLabelColor: Colors.red,
                  indicatorColor: Colors.white,
                  controller: _controller,
                  tabs:  [
                    Tab(text: "Open"),
                    Tab(text: "In Progress"),
                    Tab(text:widget.myself? "Close":"Completed"),
                  ],
                )
              : null,
        ),
        body: _controller != null
            ? TabBarView(
                controller: _controller,
                children: [
               load==false?   myticket1 != null && myticket1!.isNotEmpty
                      ? MyExpansionTile(ticket: myticket1,self: widget.myself,val: widget.val,)
                      : Center(child: Text('No open tickets')):Center(child: CircularProgressIndicator(color: Colors.red,)),
               load==false?myticket2 != null && myticket2!.isNotEmpty
                      ? MyExpansionTile(ticket: myticket2,self: widget.myself,val: widget.val,)
                      : Center(child: Text('No in-progress tickets')):Center(child: CircularProgressIndicator(color: Colors.red,)),
               load==false?myticket3 != null && myticket3!.isNotEmpty
                      ? MyExpansionTile(ticket: myticket3,self: widget.myself,val: widget.val,)
                      : Center(child: Text('No closed tickets')):Center(child: CircularProgressIndicator(color: Colors.red,)),
                ],
              )
            : Center(child: CircularProgressIndicator()), // Loading indicator
      ),
    );
  }
}

