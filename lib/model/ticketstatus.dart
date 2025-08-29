class MasterDataResponse {
  final List<MasterData>? getMasterData;
  final String? result;
  final String? status;

  MasterDataResponse({this.getMasterData, this.result, this.status});

  factory MasterDataResponse.fromJson(Map<String, dynamic> json) {
    return MasterDataResponse(
      getMasterData: (json['getMasterData'] as List<dynamic>?)
          ?.map((item) => MasterData.fromJson(item))
          .toList(),
      result: json['result'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'getMasterData': getMasterData?.map((item) => item.toJson()).toList(),
      'result': result,
      'status': status,
    };
  }
}

class MasterData {
  final int? idStatus;
  final String? status;

  MasterData({this.idStatus, this.status});

  factory MasterData.fromJson(Map<String, dynamic> json) {
    return MasterData(
      idStatus: json['idStatus'] as int?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idStatus': idStatus,
      'status': status,
    };
  }
}
