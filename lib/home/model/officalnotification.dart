class officalnotification {
  String? cusId;
  List<ChitNotification>? chitNotification;

  officalnotification({this.cusId, this.chitNotification});

  officalnotification.fromJson(Map<String, dynamic> json) {
    cusId = json['cus_id'];
    if (json['Chit_notification'] != null) {
      chitNotification = <ChitNotification>[];
      json['Chit_notification'].forEach((v) {
        chitNotification!.add(new ChitNotification.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cus_id'] = this.cusId;
    if (this.chitNotification != null) {
      data['Chit_notification'] =
          this.chitNotification!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ChitNotification {
  String? chitName;
  String? chitValue;
  String? message;

  ChitNotification({this.chitName, this.chitValue, this.message});

  ChitNotification.fromJson(Map<String, dynamic> json) {
    chitName = json['chit_name'];
    chitValue = json['Chit Value'];
    message = json['Message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['chit_name'] = this.chitName;
    data['Chit Value'] = this.chitValue;
    data['Message'] = this.message;
    return data;
  }
}
