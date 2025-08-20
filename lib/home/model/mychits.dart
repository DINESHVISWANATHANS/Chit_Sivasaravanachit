class Mychits {
  final String? cusId;
  final List<MonthlyList>? monthlyList;

  Mychits({this.cusId, this.monthlyList});

  factory Mychits.fromJson(Map<String, dynamic> json) {
    return Mychits(
      cusId: json['cus_id'],
      monthlyList: (json['monthly_list'] as List<dynamic>?)
          ?.map((v) => MonthlyList.fromJson(v as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cus_id': cusId,
      'monthly_list': monthlyList?.map((v) => v.toJson()).toList(),
    };
  }
}

class MonthlyList {
  final String? chitName;
  final String? chitValue;
  final String? noIns;
  final String? paidDue;
  final String? actionDate;
  final String? status;
  final String? currentBalance;
  final String? insAmount;

  MonthlyList({
    this.chitName,
    this.chitValue,
    this.noIns,
    this.paidDue,
    this.actionDate,
    this.status,
    this.currentBalance,
    this.insAmount,
  });

  factory MonthlyList.fromJson(Map<String, dynamic> json) {
    return MonthlyList(
      chitName: json['Chit Name'],
      chitValue: json['Chit Value'],
      noIns: json['No Ins'],
      paidDue: json['Paid Due'],
      actionDate: json['Action Date'],
      status: json['Status '],
      currentBalance: json['Current Balance '],
      insAmount: json['Ins Amount '],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Chit Name': chitName,
      'Chit Value': chitValue,
      'No Ins': noIns,
      'Paid Due': paidDue,
      'Action Date': actionDate,
      'Status ': status,
      'Current Balance ': currentBalance,
      'Ins Amount ': insAmount,
    };
  }
}
