class DashResponse {
  Data data;
  List<dynamic>? errorList;

  DashResponse({required this.data, this.errorList});

  factory DashResponse.fromJson(Map<String, dynamic> json) {
    return DashResponse(
      data: Data.fromJson(json['data']),
      errorList: json['errorList'] != null ? List<dynamic>.from(json['errorList']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.toJson(),
      'errorList': errorList,
    };
  }
}

class Data {
  dynamic result;
  dynamic status;
  List<DashDataTable1>? dataTable1;
  List<DashDataTable2>? dataTable2;
  dynamic dataTable3;
  dynamic dataTable4;
  dynamic dataTable5;
  dynamic dataTable6;

  Data({
    this.result,
    this.status,
    this.dataTable1,
    this.dataTable2,
    this.dataTable3,
    this.dataTable4,
    this.dataTable5,
    this.dataTable6,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      result: json['result'],
      status: json['status'],
      dataTable1: json['dataTable1'] != null ? List<DashDataTable1>.from(json['dataTable1'].map((x) => DashDataTable1.fromJson(x))) : null,
      dataTable2: json['dataTable2'] != null ? List<DashDataTable2>.from(json['dataTable2'].map((x) => DashDataTable2.fromJson(x))) : null,
      dataTable3: json['dataTable3'],
      dataTable4: json['dataTable4'],
      dataTable5: json['dataTable5'],
      dataTable6: json['dataTable6'],
    );
  }

  Map<String, dynamic> toJson() {
    return {


      'result': result,
      'status': status,
      'dataTable1': dataTable1 != null ? dataTable1!.map((x) => x.toJson()).toList() : null,
      'dataTable2': dataTable2 != null ? dataTable2!.map((x) => x.toJson()).toList() : null,
      'dataTable3': dataTable3,
      'dataTable4': dataTable4,
      'dataTable5': dataTable5,
      'dataTable6': dataTable6,
    };
  }
}

class DashDataTable1 {
  int totalTickets;
  int openTickets;
  int inProgressTickets;
  int completedTickets;
  int closedTickets;
  int forwardedTickets;
  int overdueTickets;

  DashDataTable1({
    required this.totalTickets,
    required this.openTickets,
    required this.inProgressTickets,
    required this.completedTickets,
    required this.closedTickets,
    required this.forwardedTickets,
    required this.overdueTickets,
  });

  factory DashDataTable1.fromJson(Map<String, dynamic> json) {
    return DashDataTable1(
      totalTickets: json['totalTickets'],
      openTickets: json['openTickets'],
      inProgressTickets: json['inProgressTickets'],
      completedTickets: json['completedTickets'],
      closedTickets: json['closedTickets'],
      forwardedTickets: json['forwardedTickets'],
      overdueTickets: json['overdueTickets'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalTickets': totalTickets,
      'openTickets': openTickets,
      'inProgressTickets': inProgressTickets,
      'completedTickets': completedTickets,
      'closedTickets': closedTickets,
      'forwardedTickets': forwardedTickets,
      'overdueTickets': overdueTickets,
    };
  }
}

class DashDataTable2 {
  int idDepartment;
  String department;
  int totalTickets;
  int openTickets;
  int inProgressTickets;
  int closedTickets;
  int closedPercentage;

  DashDataTable2({
    required this.idDepartment,
    required this.department,
    required this.totalTickets,
    required this.openTickets,
    required this.inProgressTickets,
    required this.closedTickets,
    required this.closedPercentage,
  });

  factory DashDataTable2.fromJson(Map<String, dynamic> json) {
    return DashDataTable2(
      idDepartment: json['idDepartment'],
      department: json['department'],
      totalTickets: json['totalTickets'],
      openTickets: json['openTickets'],
      inProgressTickets: json['inprogressTickets'],
      closedTickets: json['closedTickets'],
      closedPercentage: json['closedPercentage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idDepartment': idDepartment,
      'department': department,
      'totalTickets': totalTickets,
      'openTickets': openTickets,
      'inprogressTickets': inProgressTickets,
      'closedTickets': closedTickets,
      'closedPercentage': closedPercentage,
    };
  }
}
