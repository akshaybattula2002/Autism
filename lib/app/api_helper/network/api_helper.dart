import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../constants/api_urls.dart';
import '../response/exception.dart';
import '../response/response_check.dart';

class NetworkApiService {
  // Using http package instead of dio
  Future<dynamic> getApi({required String urll, String? bearerToken}) async {
    late var jsonResponse;
    try {
      final headers = <String, String>{};

      if (bearerToken != null && bearerToken.isNotEmpty) {
        headers['Authorization'] = 'Bearer $bearerToken';
      }

      var response = await http.get(
        Uri.parse("${AppUrl.baseUrl}$urll"),
        headers: headers,
      );

      if (response.statusCode == 200) {
        jsonResponse = response.bodyBytes; // Get raw binary data
      } else {
        throw FetchDataException("Failed to load data, status code: ${response.statusCode}");
      }
    } on SocketException {
      throw FetchDataException("No internet");
    }

    return jsonResponse;
  }


  Future postApi({required String url, required Map<String, String> formData}) async {
    late var jsonResponse;

    try {
      var response = await http.post(
        Uri.parse("${AppUrl.baseUrl}${url}"),
        headers: {
          "Content-Type": "application/x-www-form-urlencoded",
        },
        body: formData,
      );

      // If the response status code is 200 (OK)
      if (response.statusCode == 200) {
        jsonResponse = checkResponse(json.decode(response.body));  // Assuming your checkREsponse handles the response
      } else {
        throw FetchDataException("Failed to load data, status code: ${response.statusCode}");
      }
    } on SocketException {
      throw FetchDataException("No internet");
    }
    return jsonResponse;
  }

  Future<http.Response> postApiRaw({
    required String url,
    required Map<String, dynamic> formData, // dynamic to allow File
    String? bearerToken,
  }) async
  {
    try {
      http.Response response;

      if (formData.values.any((element) => element is http.MultipartFile)) {
        // If we have a file, use MultipartRequest
        var request = http.MultipartRequest('POST', Uri.parse("${AppUrl.baseUrl}$url"));

        if (bearerToken != null && bearerToken.isNotEmpty) {
          request.headers['Authorization'] = 'Bearer $bearerToken';
        }

        // Add all fields except MultipartFile
        formData.forEach((key, value) {
          if (value is String) {
            request.fields[key] = value;
          } else if (value is http.MultipartFile) {
            request.files.add(value);
          }
        });

        var streamedResponse = await request.send();
        response = await http.Response.fromStream(streamedResponse);

      } else {
        // Regular x-www-form-urlencoded request
        final headers = {"Content-Type": "application/x-www-form-urlencoded"};
        if (bearerToken != null && bearerToken.isNotEmpty) {
          headers['Authorization'] = 'Bearer $bearerToken';
        }

        response = await http.post(
          Uri.parse("${AppUrl.baseUrl}$url"),
          headers: headers,
          body: formData.map((key, value) => MapEntry(key, value.toString())),
        );
      }

      // Handle status codes
      if ([200,201, 400, 401,422, 403, 409].contains(response.statusCode)) {
        return response;
      } else {
        throw FetchDataException("Failed to load data, status code: ${response.statusCode}");
      }
    } on SocketException {
      throw FetchDataException("No internet connection");
    }
  }



  Future<http.Response> postApiRawJson({
    required String url,
    required Map<String, dynamic> data,
    String? bearerToken,
  }) async {
    try {
      final headers = <String, String>{
        'Content-Type': 'application/json', // JSON content type
      };

      if (bearerToken != null && bearerToken.isNotEmpty) {
        headers['Authorization'] = 'Bearer $bearerToken';
      }

      final response = await http.post(
        Uri.parse("${AppUrl.baseUrl}$url"),
        headers: headers,
        body: json.encode(data), // encode map to JSON
      );

      if ([200, 201, 400, 401, 422, 403, 409].contains(response.statusCode)) {
        return response;
      } else {
        throw FetchDataException(
            "Failed to load data, status code: ${response.statusCode}");
      }
    } on SocketException {
      throw FetchDataException("No internet connection");
    }
  }




}
