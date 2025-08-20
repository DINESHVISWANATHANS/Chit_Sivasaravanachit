class imageurl {
  List<String>? slides;

  imageurl({this.slides});

  imageurl.fromJson(Map<String, dynamic> json) {
    slides = json['slides'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['slides'] = this.slides;
    return data;
  }
}
