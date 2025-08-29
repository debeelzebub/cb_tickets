class TicketResponse {
  List<Ticket>? dataTable1;
  List<Ticket>? dataTable2;
  List<Ticket>? dataTable3;
  dynamic dataTable4;
  dynamic dataTable5;
  dynamic dataTable6;

  TicketResponse({
    this.dataTable1,
    this.dataTable2,
    this.dataTable3,
    this.dataTable4,
    this.dataTable5,
    this.dataTable6,
  });

  factory TicketResponse.fromJson(Map<String, dynamic> json) {
    return TicketResponse(
      dataTable1: json['dataTable1'] != null
          ? (json['dataTable1'] as List)
              .map((i) => Ticket.fromJson(i))
              .toList()
          : null,
      dataTable2: json['dataTable2'] != null
          ? (json['dataTable2'] as List)
              .map((i) => Ticket.fromJson(i))
              .toList()
          : null,
      dataTable3: json['dataTable3'] != null
          ? (json['dataTable3'] as List)
              .map((i) => Ticket.fromJson(i))
              .toList()
          : null,
      dataTable4: json['dataTable4'],
      dataTable5: json['dataTable5'],
      dataTable6: json['dataTable6'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dataTable1': dataTable1?.map((e) => e.toJson()).toList(),
      'dataTable2': dataTable2?.map((e) => e.toJson()).toList(),
      'dataTable3': dataTable3?.map((e) => e.toJson()).toList(),
      'dataTable4': dataTable4,
      'dataTable5': dataTable5,
      'dataTable6': dataTable6,
    };
  }
}

class Ticket {
  int? idTicket;
  String? ticketNumber;
  DateTime? ticketDate;
  String? issue;
  String? priority;
  String? remarks;
  DateTime? targetDate;
  String? idTicketEncrypted;
  String? assignedEmployee;
  String? issueRaisedBy;

  Ticket({
    this.idTicket,
    this.ticketNumber,
    this.ticketDate,
    this.issue,
    this.priority,
    this.remarks,
    this.targetDate,
    this.idTicketEncrypted,
    this.assignedEmployee,
    this.issueRaisedBy,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      idTicket: json['idTicket'],
      ticketNumber: json['ticketNumber'],
      ticketDate: json['ticketDate'] != null
          ? DateTime.parse(json['ticketDate'])
          : null,
      issue: json['issue'],
      priority: json['priority'],
      remarks: json['remarks'],
      targetDate: json['targetDate'] != null
          ? DateTime.parse(json['targetDate'])
          : null,
      idTicketEncrypted: json['idTicketEncrypted'],
      assignedEmployee: json['assignedEmployee'],
      issueRaisedBy: json['issueRaisedBy'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idTicket': idTicket,
      'ticketNumber': ticketNumber,
      'ticketDate': ticketDate?.toIso8601String(),
      'issue': issue,
      'priority': priority,
      'remarks': remarks,
      'targetDate': targetDate?.toIso8601String(),
      'idTicketEncrypted': idTicketEncrypted,
      'assignedEmployee': assignedEmployee,
      'issueRaisedBy': issueRaisedBy,
    };
  }
}
