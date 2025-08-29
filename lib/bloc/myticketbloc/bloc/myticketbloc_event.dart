part of 'myticketbloc_bloc.dart';


abstract class MyRaisedticketBlocEvent extends Equatable {
   const MyRaisedticketBlocEvent();

  @override
  List<Object> get props => [];
}

class MyRaisedTicketEvent extends MyRaisedticketBlocEvent {
  final int? companyid;
  final int? createdby;
  final int? actionid;
  MyRaisedTicketEvent({
    required this.companyid,
    required this.createdby,
    required this.actionid
  });
}
class MyDeptTicketEvent extends MyRaisedticketBlocEvent {
  final int? companyid;
  final int? createdby;
  final int? actionid;
  final int? deptid;
  MyDeptTicketEvent({
    required this.companyid,
    required this.createdby,
    required this.actionid,
    required this.deptid
  });
}
