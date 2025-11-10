
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'exception.dart';

dynamic checkResponse(http.Response response) {
  if (response.statusCode == 200) {
    // Parse the response body (assuming it is JSON)
    var data = json.decode(response.body);
    return data;
  } else if (response.statusCode == 400) {
    // Handle bad request error
    return BadRequestException(response.body); // Using response.body for error message
  } else if (response.statusCode == 401) {
    // Handle unauthorized error
    return UnAuthorisedException(response.body); // Using response.body for error message
  } else {
    // Handle all other errors
    return FetchDataException("Error occurred while communicating with the server. Status code: ${response.statusCode}");
  }
}

