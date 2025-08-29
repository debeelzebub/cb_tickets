import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:cb_ticket/api/api.dart';
import 'package:cb_ticket/model/mytickets.dart';
import 'package:cb_ticket/model/ticketstatus.dart';

part 'myticketbloc_event.dart';
part 'myticketbloc_state.dart';

class MyTicketRaiseBlocBloc extends Bloc<MyRaisedticketBlocEvent,TicketMyBlocState> {
  ApiService apiService = ApiService();
  MyTicketRaiseBlocBloc() : super(MyTicketRaiseBlocInitial());
   Stream<TicketMyBlocState> mapEventToState(MyRaisedticketBlocEvent event) async* {
    if (event is MyRaisedTicketEvent) {
      yield* myraisedticketevent(companyid:event.companyid,createdBy: event.createdby,actionid: event.actionid );
         }
    if (event is MyDeptTicketEvent) {
      yield* mydeptticketevent(companyid:event.companyid,createdBy: event.createdby,deptid: event.deptid,actionid: event.actionid );
         }
  }

   Stream<TicketMyBlocState> myraisedticketevent({ 
  required int? companyid,
  required int? createdBy,
  required int? actionid
    }
  ) async* {
      yield MyTicketRaiseBlocLoading();

        final response = await apiService.getmyticket(companyid,createdBy,actionid);
        
      if(response != null){
        print("respomse ${response.dataTable1}");
         final dataTable1 = (response.dataTable1 != null && response.dataTable1!.isNotEmpty) ? response.dataTable1 : null;
        final dataTable2 = (response.dataTable2 != null && response.dataTable2!.isNotEmpty) ? response.dataTable2 : null;
        final dataTable3 = (response.dataTable3 != null && response.dataTable3!.isNotEmpty) ? response.dataTable3 : null;

        yield MyTicketRaiseBlocSuccess(dataTable1,dataTable2,dataTable3);
      } else {
        print("respomse.....");
        yield MyTicketRaiseBlocFailure("No Tickets");
      }
    }
   Stream<TicketMyBlocState> mydeptticketevent({ 
  required int? companyid,
  required int? createdBy,
  required int? deptid,
  required int? actionid
    }
  ) async* {
      yield MyTicketRaiseBlocLoading();

        final response = await apiService.getmyticketdept(companyid,createdBy,actionid,deptid);
        
      if(response != null){
        print("respomse ${response.dataTable1}");
        yield MyTicketRaiseBlocSuccess(response.dataTable1,response.dataTable2,response.dataTable3);
      } else {
        print("respomse.....");
        yield MyTicketRaiseBlocFailure("No Tickets");
      }
    }
  
}
