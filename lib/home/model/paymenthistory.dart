class paymenthistory {
  List<Receipts>? receipts;
  paymenthistory({this.receipts});

  paymenthistory.fromJson(Map<String, dynamic> json) {
    if (json['receipts'] != null) {
      receipts = <Receipts>[];
      json['receipts'].forEach((v) { 
        receipts!.add(new Receipts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.receipts != null) {
      data['receipts'] = this.receipts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Receipts {
  String? gname;
  String? amount;
  String? data;

  Receipts({this.gname, this.amount, this.data});

  Receipts.fromJson(Map<String, dynamic> json) {
    gname = json['gname'];
    amount = json['amount'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['gname'] = this.gname;
    data['amount'] = this.amount;
    data['data'] = this.data;
    return data;
  }
}
