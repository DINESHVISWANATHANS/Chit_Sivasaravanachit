class Profile {
  UserDetails? userDetails;
  bool? error;
  String? errorMsg;

  Profile({this.userDetails, this.error, this.errorMsg});

  // Factory constructor for JSON deserialization
  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      userDetails: json['User Details'] != null
          ? UserDetails.fromJson(json['User Details'])
          : null,
      error: json['error'],
      errorMsg: json['error_msg'],
    );
  }

  // Convert instance to JSON
  Map<String, dynamic> toJson() {
    return {
      if (userDetails != null) 'User Details': userDetails!.toJson(),
      'error': error,
      'error_msg': errorMsg,
    };
  }
}

class UserDetails {
  String? name;
  String? mobile;
  String? email;
  String? address;
  String? cusid;

  UserDetails({this.name, this.mobile, this.email, this.address, this.cusid});

  // Factory constructor for JSON deserialization
  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      name: json['name'],
      mobile: json['mobile'],
      email: json['email'],
      address: json['address'],
      cusid: json['cus_id'],
    );
  }

  // Convert instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'mobile': mobile,
      'email': email,
      'address': address,
      'cus_id': cusid,
    };
  }
}
