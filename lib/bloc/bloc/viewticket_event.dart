part of 'viewticket_bloc.dart';


abstract class ViewRaisedticketBlocEvent extends Equatable {
   const ViewRaisedticketBlocEvent();

  @override
  List<Object> get props => [];
}

class ViewRaisedTicketEvent extends ViewRaisedticketBlocEvent {
  final int? companyid;
  final int? createdby;
  final String? encrptid;
  ViewRaisedTicketEvent({
    required this.companyid,
    required this.createdby,
    required this.encrptid
  });
}
