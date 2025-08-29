class TicketData {
  final List<DataTable1>? dataTable1;
  final List<DataTable2>? dataTable2;
  final List<DataTable3>? dataTable3;

  TicketData({
     this.dataTable1,
     this.dataTable2,
     this.dataTable3,
  });

  factory TicketData.fromJson(Map<String, dynamic> json) {
    return TicketData(
      dataTable1:json['dataTable1'] != null ?(json['dataTable1'] as List<dynamic>)
          .map((item) => DataTable1.fromJson(item))
          .toList():null,
      dataTable2:json['dataTable2'] != null? (json['dataTable2'] as List<dynamic>)
          .map((item) => DataTable2.fromJson(item))
          .toList():null,
      dataTable3:json['dataTable3'] != null? (json['dataTable3'] as List<dynamic>)
          .map((item) => DataTable3.fromJson(item))
          .toList():null,
    );
  }

  Map<String, dynamic> toJson() => {
        'dataTable1': dataTable1!.map((e) => e.toJson()).toList(),
        'dataTable2': dataTable2!.map((e) => e.toJson()).toList(),
        'dataTable3': dataTable3!.map((e) => e.toJson()).toList(),
      };
}
class DataTable3 {
  final int? idTicket;
  final int? idComplaintsTracker;
  final int? idComplaintDocs;
  final String? fileName;
  final String? fileType;
  final String? document;
  final String? status;
  final int? idStatus;
  final int? idComplaintTrackingDocuments;

  DataTable3({
     this.idTicket,
     this.idComplaintsTracker,
     this.idComplaintDocs,
     this.fileName,
     this.fileType,
     this.document,
     this.status,
     this.idStatus,
     this.idComplaintTrackingDocuments,
  });

  factory DataTable3.fromJson(Map<String, dynamic> json) {
    return DataTable3(
      idTicket: json['idTicket'],
      idComplaintsTracker: json['idComplaintsTracker'],
      idComplaintDocs: json['idComplaintDocs'],
      fileName: json['fileName'],
      fileType: json['fileType'],
      document: json['document'],
      status: json['status'],
      idStatus: json['idStatus'],
      idComplaintTrackingDocuments: json['idComplaintTrackingDocuments'],
    );
  }

  Map<String, dynamic> toJson() => {
        'idTicket': idTicket,
        'idComplaintsTracker': idComplaintsTracker,
        'idComplaintDocs': idComplaintDocs,
        'fileName': fileName,
        'fileType': fileType,
        'document': document,
        'status': status,
        'idStatus': idStatus,
        'idComplaintTrackingDocuments': idComplaintTrackingDocuments,
      };
}
class DataTable2 {
  final int? idTicket;
  final int? slNo;
  final String? status;
  final DateTime? updatedOn;
  final String? updatedBy;
  final String? remarks;
  final String? assignedTo;
  final DateTime? targetDate;
  final String? timeTaken;

  DataTable2({
     this.idTicket,
     this.slNo,
     this.status,
     this.updatedOn,
     this.updatedBy,
     this.remarks,
     this.assignedTo,
     this.targetDate,
    this.timeTaken,
  });

  factory DataTable2.fromJson(Map<String, dynamic> json) {
    return DataTable2(
      idTicket: json['idTicket']??"",
      slNo: json['slNO']??"",
      status: json['status']??"",
      updatedOn:json['updatedOn']!=null? DateTime.parse(json['updatedOn']):null,
      updatedBy: json['updatedBy'].trim()??"",
      remarks: json['remarks']??"",
      assignedTo: json['assignedTo']??"",
      targetDate:json['targetDate']!=null? DateTime.parse(json['targetDate']):null,
      timeTaken: json['timeTaken']??"",
    );
  }

  Map<String, dynamic> toJson() => {
        'idTicket': idTicket,
        'slNO': slNo,
        'status': status,
        'updatedOn': updatedOn!.toIso8601String()??"",
        'updatedBy': updatedBy,
        'remarks': remarks,
        'assignedTo': assignedTo,
        'targetDate': targetDate!.toIso8601String(),
        'timeTaken': timeTaken,
      };
}
class DataTable1 {
  final int? idTicket;
  final String? ticketNumber;
  final DateTime? ticketDate;
  final String? issue;
  final String? priority;
  final String? remarks;
  final DateTime? targetDate;
  final int? isAllowForEdit;
  final int? idDepartment;
  final int? idRole;
  final int? idEmployee;
  final String? branch;
  final String? issueRaisedBy;
  final int? status;
  final String? statusmsg;

  DataTable1({
    this.idTicket,
    this.ticketNumber,
    this.ticketDate,
    this.issue,
    this.priority,
    this.remarks,
    this.targetDate,
    this.isAllowForEdit,
    this.idDepartment,
    this.idRole,
    this.idEmployee,
    this.branch,
    this.issueRaisedBy,
    this.status,
    this.statusmsg
  });

  factory DataTable1.fromJson(Map<String, dynamic> json) {
    return DataTable1(
      idTicket: json['idTicket'],
      ticketNumber: json['ticketNumber'],
      ticketDate: json['ticketDate'] != null ? DateTime.parse(json['ticketDate']) : null,
      issue: json['issue'],
      priority: json['priority'],
      remarks: json['remarks'],
      targetDate:json['targetDate'] != null ? DateTime.parse(json['targetDate']):null,
      isAllowForEdit: json['isAllowForEdit'],
      idDepartment: json['idDepartment'],
      idRole: json['idRole'],
      idEmployee: json['idEmployee'],
      branch: json['branch'],
      issueRaisedBy: json['issueRaisedBy'] ?? '',
      status:json['status'],
      statusmsg:json['statusMsg']
    );
  }

  Map<String, dynamic> toJson() => {
        'idTicket': idTicket,
        'ticketNumber': ticketNumber,
        'ticketDate': ticketDate!.toIso8601String(),
        'issue': issue,
        'priority': priority,
        'remarks': remarks,
        'targetDate': targetDate!.toIso8601String(),
        'isAllowForEdit': isAllowForEdit,
        'idDepartment': idDepartment,
        'idRole': idRole,
        'idEmployee': idEmployee,
        'branch': branch,
        'issueRaisedBy': issueRaisedBy,
        'status':status,
        'statusMsg':statusmsg
      };
}
