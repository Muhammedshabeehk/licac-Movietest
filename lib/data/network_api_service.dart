import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart' as dio;
import 'package:meachinetest/data/app_exceptions.dart';
import 'package:meachinetest/data/base_api_service.dart';
import 'package:meachinetest/settings/apis.dart';

class NetworkApiService implements BaseApiService {
  @override
  Future<dynamic> getGetApiResponse(
    String endPoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
    String? appned,
    String? token,
  }) async {
    try {
      var newEndPoint = appned == null ? endPoint : "$endPoint/$appned";
      var uri = Uri.https(Apis.httpBaseUrl, newEndPoint, queryParameters);
      Response response = await http.get(
        uri,
        headers: _mergedheaders(headers, token),
      );
      // if (response.statusCode == 401) {
      //   if (LoggedInUser.refreshToken != null) {
      //     await refreshToken();
      //     // return await _retry(error.requestOptions));
      //   }
      // }
      return returnResponse(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<dynamic> getPostApiResponse(
    String endPoint, {
    String? domain,
    Object? body,
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
    String? token,
    String? appned,
  }) async {
    try {
      bool isHttps = false;
      var newEndPoint = appned == null ? endPoint : "$endPoint/$appned";
      var uri = Uri.https(domain ?? Apis.httpBaseUrl, newEndPoint, queryParameters);
      Response? response = await http.post(
        uri,
        body: body != null ? jsonEncode(body) : null,
        headers: _mergedheaders(headers, token),
      );
      // if (response.statusCode == 401) {
      //   if (LoggedInUser.refreshToken != null) {
      //     await refreshToken();
      //     // return await _retry(error.requestOptions));
      //   }
      // }
      return returnResponse(response);
    } catch (e) {
      rethrow;
    }
  }

  dynamic dioReturnResponse(dio.Response? response) {
    if (response != null) {
      dynamic message;

      // var body = response.data;

      // if (body.containsKey("message")) {
      //   message = body["message"];
      // }

      switch (response.statusCode) {
        case 200:
          return response.data;
        case 400:
          throw BadRequestException(message, response.statusCode);
        case 401:
          throw UnauthorisedException(message, response.statusCode);
        case 403:
          throw UnauthorisedException(message, response.statusCode);
        case 500:
          throw FetchDataException('Something went wrong', response.statusCode);
        default:
          throw FetchDataException(message, response.statusCode);
      }
    } else {
      throw FetchDataException(
        'No internet connection',
      );
    }
  }

  final Map<String, String> _defaultHeaders = {
    'Content-Type': 'application/json',
  };

  Map<String, String>? _token(String? token) =>
      token != null ? {'Authorization': 'bearer $token'} : null;

  Map<String, String> _mergedheaders(
          Map<String, String>? headers, String? token) =>
      {..._defaultHeaders, ...?headers, ...?_token(token)};

  dynamic returnResponse(Response? response, {bool mapcheck = true}) {
    if (response != null) {
      String? message;

      if (mapcheck == true) {
        final responsebody = jsonDecode(response.body);

        var body = responsebody as Map<String, dynamic>;
        if (body.containsKey("message")) {
          message = body["message"];
        }
      }

      switch (response.statusCode) {
        case 200:
          return response.body;
        case 400:
          throw BadRequestException(message);
        case 401:
          throw UnauthorisedException(message);
        case 404:
          throw InavalidInputException(message);
        case 403:
          throw UnauthorisedException(message);
        case 500:
          throw FetchDataException(
            'Something went wrong',
          );
        default:
          throw FetchDataException(message);
      }
    } else {
      throw FetchDataException(
        'No internet connection',
      );
    }
  }
  
  @override
  Future<Uint8List> fetchImage(String imageLink) {
    // TODO: implement fetchImage
    throw UnimplementedError();
  }
}
