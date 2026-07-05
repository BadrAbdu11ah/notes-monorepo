import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:notes_api/core/class/state_request.dart';
import 'package:notes_api/core/function/check_internet.dart';

class ApiService {
  // الرابط الأساسي للسيرفر
  final String baseUrl;
  // أداة تخزين البيانات بشكل آمن ومحمي
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  ApiService({required this.baseUrl});

  // جلب التوكن المخزن من ذاكرة الهاتف
  Future<String?> getToken() async => await storage.read(key: 'token');

  // إعدادات الرأس (هدرز) وتضمين التوكن تلقائياً
  Future<Map<String, String>> _getHeaders({bool auth = true}) async {
    final headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
    if (auth) {
      final token = await getToken();
      print("Your Token is: $token");
      if (token != null) headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  // تنفيذ طلب "جيت" لجلب البيانات
  Future<Either<StateRequest, Map>> get(String endpoint) async {
    try {
      if (!await checkInternet()) {
        return const Left(StateRequest.offlinefailure);
      }
      final url = Uri.parse('$baseUrl$endpoint');
      final headers = await _getHeaders();
      var response = await http.get(url, headers: headers);
      print(
        "========================= response.statusCode: ${response.statusCode}",
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map responseBody = jsonDecode(response.body);
        print("============== responseBody: $responseBody");
        return Right(responseBody);
      } else {
        return const Left(StateRequest.failure);
      }
    } catch (e) {
      return const Left(StateRequest.serverfailure);
    }
  }

  // تنفيذ طلب "بوست" لإرسال بيانات جديدة
  Future<Either<StateRequest, Map>> post(
    String endpoint,
    Map<String, dynamic> body, {
    bool auth = true,
  }) async {
    try {
      if (!await checkInternet()) {
        return const Left(StateRequest.offlinefailure);
      }
      final url = Uri.parse('$baseUrl$endpoint');
      final headers = await _getHeaders(auth: auth);
      // تحويل البيانات لملف "جيسون" قبل الإرسال
      var response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(body),
      );
      print(
        "========================= response.statusCode: ${response.statusCode}",
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map responseBody = jsonDecode(response.body);
        print("============== responseBody: $responseBody");
        return Right(responseBody);
      } else {
        return const Left(StateRequest.failure);
      }
    } catch (e) {
      return const Left(StateRequest.serverfailure);
    }
  }

  // تنفيذ طلب "بوت" لتحديث بيانات موجودة
  Future<Either<StateRequest, Map>> put(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    try {
      if (!await checkInternet()) {
        return const Left(StateRequest.offlinefailure);
      }
      final url = Uri.parse('$baseUrl$endpoint');
      final headers = await _getHeaders();
      var response = await http.put(
        url,
        headers: headers,
        body: jsonEncode(body),
      );
      print(
        "========================= response.statusCode: ${response.statusCode}",
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map responseBody = jsonDecode(response.body);
        print("============== responseBody: $responseBody");
        return Right(responseBody);
      } else {
        return const Left(StateRequest.failure);
      }
    } catch (e) {
      return const Left(StateRequest.serverfailure);
    }
  }

  // تنفيذ طلب "دليت" لحذف البيانات
  Future<bool> delete(String endpoint) async {
    try {
      final url = Uri.parse('$baseUrl$endpoint');
      final headers = await _getHeaders();
      var response = await http.delete(url, headers: headers);
      print(
        "========================= response.statusCode: ${response.statusCode}",
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
