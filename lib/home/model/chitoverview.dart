class chitoverview {
  String? name;
  int? totalChValue;
  int? pChValue;
  int? upChValue;
  double? interest;
  int? principal;
  int? tolDueAmt;

  chitoverview(
      {this.name,
      this.totalChValue,
      this.pChValue,
      this.upChValue,
      this.interest,
      this.principal,
      this.tolDueAmt});

  chitoverview.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    totalChValue = json['total_ch_value'];
    pChValue = json['p_ch_value'];
    upChValue = json['up_ch_value'];
    interest = json['interest'];
    principal = json['principal'];
    tolDueAmt = json['tol_due_amt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['total_ch_value'] = this.totalChValue;
    data['p_ch_value'] = this.pChValue;
    data['up_ch_value'] = this.upChValue;
    data['interest'] = this.interest;
    data['principal'] = this.principal;
    data['tol_due_amt'] = this.tolDueAmt;
    return data;
  }
}
