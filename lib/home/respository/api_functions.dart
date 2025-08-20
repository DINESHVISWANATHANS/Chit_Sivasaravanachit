// ignore_for_file: use_build_context_synchronously, avoid_print, deprecated_member_use

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sivasaravanachit/home/model/chithistory.dart';
import 'package:sivasaravanachit/home/model/chitoverview.dart';
import 'package:sivasaravanachit/home/model/chitplans.dart';
import 'package:sivasaravanachit/home/model/imageurl.dart';
import 'package:sivasaravanachit/home/model/mychits.dart';
import 'package:sivasaravanachit/home/model/notificationpayment.dart';
import 'package:sivasaravanachit/home/model/officalnotification.dart';
import 'package:sivasaravanachit/home/model/paymenthistory.dart';
import 'package:sivasaravanachit/home/model/profile.dart';
import 'package:sivasaravanachit/home/view/bottom_nav_bar.dart';
import 'package:sivasaravanachit/home/view/login/intro_page.dart';
import 'package:sivasaravanachit/utils/router_function.dart';
import 'package:http/http.dart' as http;

final dio = Dio();
PageRouter page = PageRouter();

class AIPCalling {
  // ignore: non_constant_identifier_names
  String cus_id = '';
  String number_1 = '';
  Future<void> mobileotp(
    String number,
    String otp,
    BuildContext context,
  ) async {
    try {
      final secureStorage = FlutterSecureStorage();
      final response = await http.post(
        Uri.parse("https://chitsoft.in/wapp/api/mobile3/"),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'type': "203",
          'cid': '54159749',
          'mobile': number,
          'id': cus_id,
          'otp': otp,
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body) as Map<String, dynamic>;
        if (responseData['error'] == false) {
          final customerId = responseData['uid'];
          if (customerId != null && customerId is String) {
            // final prefs = await SharedPreferences.getInstance();
            // await prefs.setString('customerId', customerId);
            await secureStorage.write(key: 'isLoggedIn', value: 'true');

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => BottomNavBar(),
              ),
            );
          } else {
            print('Customer ID is missing or invalid in response.');
            showErrorSnackBar(context, 'Customer ID is missing or invalid.');
          }
        } else {
          showErrorSnackBar(context, responseData['error_msg']);
        }
      } else {
        print('Unexpected response status: ${response.statusCode}');
        showErrorSnackBar(context, 'Failed to process request.');
      }
    } catch (e) {
      print('Unexpected error: $e');
      showErrorSnackBar(context, 'Unexpected error occurred: $e');
    }
  }

  Future<void> loginPage(
    String userid,
    String password,
    BuildContext context,
  ) async {
    print('userId : $userid');
    print('password : $password');
    final secureStorage = FlutterSecureStorage();
    try {
      final response = await http.post(
        Uri.parse("https://chitsoft.in/wapp/api/mobile3/"),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'type': "201",
          'cid': '54159749',
          'user_id': userid,
          'password': password,
        },
      );
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body) as Map<String, dynamic>;
        if (responseData['error'] == false) {
          final cusId = responseData['cus_id'];
          if (cusId != null) {
            await secureStorage.write(key: 'isLoggedIn', value: 'true');
            print('Customer ID: $cusId');
            // final prefs = await SharedPreferences.getInstance();
            // await prefs.setString('customerId', cusId);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => BottomNavBar(),
              ),
            );
            // final String? action = prefs.getString('customerId');
            // print('customerId : $action');
          } else {
            showErrorSnackBar(context, 'Customer ID missing in response.');
          }
        } else {
          String errorMsg =
              responseData['error_msg'] ?? 'Unknown error occurred';
          showErrorSnackBar(context, errorMsg);
        }
      } else {
        showErrorSnackBar(
            context, 'Unexpected response status: ${response.statusCode}');
      }
    } catch (e) {
      print('Unexpected error: $e');
      showErrorSnackBar(context, 'Unexpected error occurred: $e');
    }
  }

  Future<void> logout(BuildContext context) async {
    // final prefs = await SharedPreferences.getInstance();
    final secureStorage = FlutterSecureStorage();
    await secureStorage.delete(key: 'isLoggedIn');
    // await prefs.clear();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const IntroPage(),
      ),
    );
  }

  void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
    );
  }

  Future<void> mobilenum(String number, BuildContext context) async {
    print(number);
    try {
      final response = await http.post(
        Uri.parse("https://chitsoft.in/wapp/api/mobile3/"),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'type': "202",
          'cid': '54159749',
          'mobile': number,
        },
      );
      if (response.statusCode == 200) {
        print(response.body);
        final responseData = jsonDecode(response.body) as Map<String, dynamic>;
        if (responseData['error'] == false) {
          cus_id = responseData['cus_id'];
          print(cus_id);
          number_1 = number;
        } else {
          print('Error: ${responseData['error_msg']}');
        }
      }
    } catch (e) {
      if (e is DioError) {
        print('DioError: ${e.response?.data ?? e.message}');
        // Handle DioError navigation or feedback
      } else {
        print('Unexpected error: $e');
      }
    }
  }

  Future<ChitHistory> chithistory() async {
    try {
      final response = await dio.get(
        'https://chitsoft.in/wapp/api/mobile3/',
        queryParameters: {
          'type': '208',
          'cid': '54159749',
          'cus_id': '298',
        },
      );
      print('Response Data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return ChitHistory.fromJson(data);
        } else {
          throw Exception(
              'Unexpected data format received: ${data.runtimeType}');
        }
      } else {
        throw Exception('Failed to load data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

Future<officalnotification> Officalnotification() async {
    try {
      final response = await dio.get(
        'https://chitsoft.in/wapp/api/mobile3/',
        queryParameters: {
          'type': '216',
          'cid': '54159749',
          'cus_id': '298',
        },
      );
      print('Response Data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return officalnotification.fromJson(data);
        } else {
          throw Exception(
              'Unexpected data format received: ${data.runtimeType}');
        }
      } else {
        throw Exception('Failed to load data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }
  Future<chitoverview> Chitoverview() async {
    try {
      final response = await dio.get(
        'https://chitsoft.in/wapp/api/mobile3/',
        queryParameters: {
          'type': '214',
          'cid': '54159749',
          'led_id': '820',
        },
      );
      print('Response Data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return chitoverview.fromJson(data);
        } else {
          throw Exception(
              'Unexpected data format received: ${data.runtimeType}');
        }
      } else {
        throw Exception('Failed to load data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  Future<paymenthistory> Paymenthistory() async {
    try {
      final response = await dio.get(
        'https://chitsoft.in/wapp/api/mobile3/',
        queryParameters: {
          'type': '209',
          'cid': '54159749',
          'led_id': '820',
        },
      );
      print('Response Data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return paymenthistory.fromJson(data);
        } else {
          throw Exception(
              'Unexpected data format received: ${data.runtimeType}');
        }
      } else {
        throw Exception('Failed to load data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  Future<notificationpayment> notificationpay() async {
    try {
      final response = await dio.get(
        'https://chitsoft.in/wapp/api/mobile3/',
        queryParameters: {
          'type': '215',
          'cid': '54159749',
          'cus_id': '298',
        },
      );
      print('Response Data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return notificationpayment.fromJson(data);
        } else {
          throw Exception(
              'Unexpected data format received: ${data.runtimeType}');
        }
      } else {
        throw Exception('Failed to load data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  Future<imageurl> imagepart() async {
    try {
      final response = await dio.get(
        'https://chitsoft.in/wapp/api/mobile3/',
        queryParameters: {
          'type': '213',
          'cid': '54159749',
        },
      );
      print('Response Data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return imageurl.fromJson(data);
        } else {
          throw Exception(
              'Unexpected data format received: ${data.runtimeType}');
        }
      } else {
        throw Exception('Failed to load data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  Future<ChitPlans> chitplan() async {
    try {
      final response = await dio.get(
        'https://chitsoft.in/wapp/api/mobile3/',
        queryParameters: {
          'type': '211',
          'cid': '54159749',
          'cus_id': '298',
        },
      );
      print('Response Data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return ChitPlans.fromJson(data);
        } else {
          throw Exception(
              'Unexpected data format received: ${data.runtimeType}');
        }
      } else {
        throw Exception('Failed to load data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  Future<Mychits> mychits() async {
    try {
      final response = await dio.get(
        'https://chitsoft.in/wapp/api/mobile3/',
        queryParameters: {
          'type': '206',
          'cid': '54159749',
          'cus_id': '298',
        },
      );
      print('Response Data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return Mychits.fromJson(data);
        } else {
          throw Exception(
              'Unexpected data format received: ${data.runtimeType}');
        }
      } else {
        throw Exception('Failed to load data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  Future<Profile> profileget() async {
    try {
      final response = await dio.get(
        'https://chitsoft.in/wapp/api/mobile3/',
        queryParameters: {
          'type': '204',
          'cid': '54159749',
          'cus_id': '1441',
        },
      );
      print('Response Data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return Profile.fromJson(data);
        } else {
          throw Exception(
              'Unexpected data format received: ${data.runtimeType}');
        }
      } else {
        throw Exception('Failed to load data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  Future<void> profilepost(String email, String address) async {
    try {
      final url = Uri.parse('https://chitsoft.in/wapp/api/mobile3/');
      final body = {
        'type': '205',
        'cid': '54159749',
        'cus_id': '1441',
        'email': email,
        'address': address,
      };

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      print('Raw Response Body: ${response.body}');

      if (response.statusCode == 200) {
        try {
          final data = json.decode(response.body);
          print('Parsed Response: $data');

          if (data['status'] == 'success') {
            print('Profile updated successfully');
          } else {
            throw Exception('API Error: ${data['message']}');
          }
        } catch (e) {
          print('Failed to parse response as JSON: $e');
          throw Exception('Failed to parse response: $e');
        }
      } else {
        throw Exception(
            'Unexpected response status: ${response.statusCode} - ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error occurred: $e');
      throw Exception('Error occurred while updating profile: $e');
    }
  }
}
