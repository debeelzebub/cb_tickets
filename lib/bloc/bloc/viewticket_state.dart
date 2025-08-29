part of 'viewticket_bloc.dart';



abstract class ViewTicketMyBlocState extends Equatable {
   const ViewTicketMyBlocState ();

  @override
  List<Object> get props => [];
}

final class ViewTicketRaiseBlocInitial extends ViewTicketMyBlocState  {}
class ViewTicketRaiseBlocLoading extends ViewTicketMyBlocState  {}

class ViewTicketRaiseBlocSuccess extends ViewTicketMyBlocState  {
  final List<DataTable1>? myticket1;
  final List<DataTable2>?  myticket2;
  final List<DataTable3>?  myticket3;

  ViewTicketRaiseBlocSuccess(this.myticket1,this.myticket2,this.myticket3);
  
}

class ViewTicketRaiseBlocFailure extends ViewTicketMyBlocState  {
  final String error;

  const ViewTicketRaiseBlocFailure(this.error);
}