class notificationpayment {
  String? cusId;
  List<Payment>? payment;

  notificationpayment({this.cusId, this.payment});

  notificationpayment.fromJson(Map<String, dynamic> json) {
    cusId = json['cus_id'];
    if (json['Payment'] != null) {
      payment = <Payment>[];
      json['Payment'].forEach((v) {
        payment!.add(new Payment.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cus_id'] = this.cusId;
    if (this.payment != null) {
      data['Payment'] = this.payment!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Payment {
  String? status;
  String? chitValue;
  String? message;

  Payment({this.status, this.chitValue, this.message});

  Payment.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    chitValue = json['Chit Value'];
    message = json['Message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['Chit Value'] = this.chitValue;
    data['Message'] = this.message;
    return data;
  }
}
