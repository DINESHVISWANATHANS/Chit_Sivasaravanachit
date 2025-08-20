class ChitPlans {
  String? cusId;
  List<MonthlyList>? monthlyList;

  ChitPlans({this.cusId, this.monthlyList});

  // Factory constructor to parse JSON into ChitPlans object
  ChitPlans.fromJson(Map<String, dynamic> json) {
    cusId = json['cus_id'];
    if (json['monthly_list'] != null) {
      monthlyList = <MonthlyList>[];
      json['monthly_list'].forEach((v) {
        monthlyList!.add(MonthlyList.fromJson(v));
      });
    }
  }

  // Method to convert ChitPlans object to JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cus_id'] = this.cusId;
    if (this.monthlyList != null) {
      data['monthly_list'] = this.monthlyList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MonthlyList {
  String? chitName;
  String? noIns;
  String? nOSub;

  MonthlyList({this.chitName, this.noIns, this.nOSub});

  // Factory constructor to parse JSON into MonthlyList object
  MonthlyList.fromJson(Map<String, dynamic> json) {
    chitName = json['Chit Name'];
    noIns = json['No Ins'];
    nOSub = json['NO Sub'];
  }

  // Method to convert MonthlyList object to JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Chit Name'] = this.chitName;
    data['No Ins'] = this.noIns;
    data['NO Sub'] = this.nOSub;
    return data;
  }
}
