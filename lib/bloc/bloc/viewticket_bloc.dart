import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:cb_ticket/api/api.dart';
import 'package:cb_ticket/model/mytickets.dart';
import 'package:cb_ticket/model/ticketview.dart';

part 'viewticket_event.dart';
part 'viewticket_state.dart';

class ViewTicketRaiseBlocBloc extends Bloc<ViewRaisedticketBlocEvent,ViewTicketMyBlocState> {
  ApiService apiService = ApiService();
  ViewTicketRaiseBlocBloc() : super(ViewTicketRaiseBlocInitial());
   Stream<ViewTicketMyBlocState> mapEventToState(ViewRaisedticketBlocEvent event) async* {
    if (event is ViewRaisedTicketEvent) {
      yield* viewraisedticketevent(companyid:event.companyid,createdBy: event.createdby,ticketenctrptid: event.encrptid );
         }
   

  }

   Stream<ViewTicketMyBlocState> viewraisedticketevent({ 
  required int? companyid,
  required int? createdBy,
  required String? ticketenctrptid,
    }
  ) async* {
      yield ViewTicketRaiseBlocLoading();

        final response = await apiService.getviewmyticket(companyid,createdBy,ticketenctrptid);
        
      if(response != null){
        print("respomse ${response.dataTable1}");
        yield ViewTicketRaiseBlocSuccess(response.dataTable1,response.dataTable2,response.dataTable3);
      } else {
        print("respomse.....");
        yield ViewTicketRaiseBlocFailure("No Tickets");
      }
    }
  
}
