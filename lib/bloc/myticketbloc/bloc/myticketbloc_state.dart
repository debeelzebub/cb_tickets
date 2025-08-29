part of 'myticketbloc_bloc.dart';


abstract class TicketMyBlocState extends Equatable {
   const TicketMyBlocState ();

  @override
  List<Object> get props => [];
}

final class MyTicketRaiseBlocInitial extends TicketMyBlocState  {}
class MyTicketRaiseBlocLoading extends TicketMyBlocState  {}

class MyTicketRaiseBlocSuccess extends TicketMyBlocState  {
  final List<Ticket>? myticket1;
  final List<Ticket>?  myticket2;
  final List<Ticket>?  myticket3;

  MyTicketRaiseBlocSuccess(this.myticket1,this.myticket2,this.myticket3);

}

class MyTicketRaiseBlocFailure extends TicketMyBlocState  {
  final String error;

  const MyTicketRaiseBlocFailure(this.error);
}

