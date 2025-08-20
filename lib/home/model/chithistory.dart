class ChitHistory {
  String? cusId;
  List<MonthlyList>? monthlyList;

  ChitHistory({this.cusId, this.monthlyList});

  ChitHistory.fromJson(Map<String, dynamic> json) {
    cusId = json['cus_id'];
    monthlyList = (json['monthly_list'] as List<dynamic>?)
        ?.map((v) => MonthlyList.fromJson(v))
        .toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cus_id'] = cusId;
    if (monthlyList != null) {
      data['monthly_list'] = monthlyList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MonthlyList {
  String? chitName;
  String? chitValue;
  String? noIns;
  String? paidDue;
  String? actionDate;
  String? status;

  MonthlyList({
    this.chitName,
    this.chitValue,
    this.noIns,
    this.paidDue,
    this.actionDate,
    this.status,
  });

  MonthlyList.fromJson(Map<String, dynamic> json) {
    chitName = json['Chit Name'];
    chitValue = json['Chit Value'];
    noIns = json['No Ins'];
    paidDue = json['Paid Due'];
    actionDate = json['Action Date'];
    status = json['Status '];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Chit Name'] = chitName;
    data['Chit Value'] = chitValue;
    data['No Ins'] = noIns;
    data['Paid Due'] = paidDue;
    data['Action Date'] = actionDate;
    data['Status '] = status;
    return data;
  }
}
