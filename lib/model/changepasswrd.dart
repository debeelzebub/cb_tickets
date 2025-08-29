class PasswordResponse {
  PasswordData data;
  List<dynamic>? errorList;

  PasswordResponse({required this.data, this.errorList});

  factory PasswordResponse.fromJson(Map<String, dynamic> json) {
    return PasswordResponse(
      data: PasswordData.fromJson(json['data']),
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

class PasswordData {
  dynamic result;
  dynamic status;
  List<PassDataTable1>? dataTable1;
  dynamic dataTable2;
  dynamic dataTable3;
  dynamic dataTable4;
  dynamic dataTable5;
  dynamic dataTable6;

  PasswordData({
    this.result,
    this.status,
    this.dataTable1,
    this.dataTable2,
    this.dataTable3,
    this.dataTable4,
    this.dataTable5,
    this.dataTable6,
  });

  factory PasswordData.fromJson(Map<String, dynamic> json) {
    return PasswordData(
      result: json['result'],
      status: json['status'],
      dataTable1: json['dataTable1'] != null ? List<PassDataTable1>.from(json['dataTable1'].map((x) => PassDataTable1.fromJson(x))) : null,
      dataTable2: json['dataTable2'],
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

class PassDataTable1 {
  int alerttype;
  String message;

  PassDataTable1({
    required this.alerttype,
    required this.message,
  });

  factory PassDataTable1.fromJson(Map<String, dynamic> json) {
    return PassDataTable1(
      alerttype: json['alertType'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'alertType': alerttype,
      'message': message,
    };
  }
}
