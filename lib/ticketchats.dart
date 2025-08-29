import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cb_ticket/model/ticketview.dart';
import 'package:chat_bubbles/chat_bubbles.dart';
class MyChats extends StatefulWidget {
  final List<DataTable2>? table2;
  const MyChats({super.key,this.table2});

  @override
  State<MyChats> createState() => _MyChatsState();
}

class _MyChatsState extends State<MyChats> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 49, 140, 182),
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text("Ticket WorkFlow"),
      ),
      body: ListView.builder(
        itemCount: widget.table2!.length,
        itemBuilder: (context, index) {
          bool isOdd = index % 2 != 0;
          final ticket=widget.table2;
        return widget.table2!.isNotEmpty?  
       Align(
          alignment: isOdd ? Alignment.centerLeft : Alignment.centerRight,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 10),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.lightBlueAccent.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            width: MediaQuery.of(context).size.width * 0.7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               isOdd ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage('assets/image/chat.png'), // Use your avatar image
                      radius: 20,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Employee Name : ${ticket![index].updatedBy} ${ticket[index].updatedOn}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text('Stage : ${ticket[index].status}'),
                        ],
                      ),
                    ),
                  ],
                ):Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Employee Name : ${ticket![index].updatedBy} ${ticket[index].updatedOn}',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text('Stage : ${ticket[index].status}'),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    CircleAvatar(
                      backgroundImage: AssetImage('assets/image/chatt.png'), // Use your avatar image
                      radius: 20,
                    ),
                    
                  ],
                ),
                SizedBox(height: 10),
                Align(
                  alignment: isOdd ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                  
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.lightBlueAccent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      ticket[index].remarks??"",
                      style: TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ):
        Container(
          alignment: isOdd ? Alignment.centerLeft : Alignment.centerRight,
          height: MediaQuery.of(context).size.height,
          child: Center(child: Text("Ticket not Processed",style: TextStyle(color: Colors.red,fontSize: 18),)),
        );
      },)
    );
  }
}