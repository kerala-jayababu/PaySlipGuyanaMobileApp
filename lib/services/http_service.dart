import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';

final apiHelper = ApiHelper();

class ApiHelper {
  static final ApiHelper _instance = ApiHelper._internal();
  factory ApiHelper() => _instance;
  String message = "Success";

  httpHeader() async {
    String token = await SharedPrefManager.shared.getToken();
    return {
      "Content-Type": "application/json",
      "Authorization":"Bearer $token",
    };
  }

  ApiHelper._internal() {
    initInterceptors();
  }

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.baseUrl,
      receiveTimeout: const Duration(seconds: 30),
      connectTimeout: const Duration(seconds: 30),
      contentType: "application/json",
      validateStatus: (int? status) => status != null,
    ),
  );

  void initInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (requestOptions, handler) {
          //debugPrint("REQUEST[${requestOptions.method}] => PATH: ${requestOptions.path}"
            //  "=> REQUEST VALUES: ${requestOptions.queryParameters} => HEADERS: ${requestOptions.headers}");
          return handler.next(requestOptions);
        },
        onResponse: (response, handler) {
          //debugPrint("RESPONSE[${response.statusCode}] => DATA: ${response.data}");
          return handler.next(response);
        },
        onError: (err, handler) async {
          //debugPrint("ERROR StatusCode[${err.response?.statusCode}]");
          //debugPrint("ERROR StatusMessage[${err.response?.statusMessage}]");
          //debugPrint("ERROR DATA[${err.response?.data}]");
          try {
            String? data = err.response?.data['error'].toString();
            //debugPrint("ERROR data [$data]");
          } catch (e) {
            //print("###Exception## $e");
          }
          return handler.next(err);
        },
      ),
    );
  }

  /// ---------------------------
  ///  Generic Request Handler
  /// ---------------------------
  Future<ApiResult<T>> _sendRequest<T>(
      Future<Response> Function() request, {
        T Function(dynamic body)? parse,
        List<String>? dataKeys,
        bool saveToken = false,
      }) async {
    try {
      final response = await request();

      final status = response.statusCode ?? 0;
      if (status >= 200 && status < 300) {
        /*if (saveToken && response.data['token'] != null) {

          final token = response.data['token'];
          await SharedPrefManager.shared.setToken(token);
          await SharedPrefManager.shared.setUserID("");

        }*/

        // Handle nested data keys
        dynamic body = response.data;
        if (dataKeys != null && dataKeys.isNotEmpty) {
          for (final key in dataKeys) {
            if (body is Map<String, dynamic> && body.containsKey(key)) {
              body = body[key];
            } else {
              return ApiResult.failure('Missing key "$key" in response data.');
            }
          }

         /* if (dataKeys.length > 1 &&
              response.data[dataKeys[0]]["current_page"] != null) {
            pagination = Pagination(
              currentPage: response.data[dataKeys[0]]["current_page"],
              perPage: response.data[dataKeys[0]]["per_page"],
              total: response.data[dataKeys[0]]["total"],
              nextPageUrl: response.data[dataKeys[0]]["next_page_url"],
            );
          } else {
            pagination = null;
          }*/
        }

        final T? parsed = (parse != null && body != null) ? parse(body) : null;

        String message = "Success";

        if (response.data is Map<String, dynamic>) {
          message = response.data["message"] ?? "Success";
        }

        return ApiResult.success(parsed, message);


       // return ApiResult.success(parsed, response.data["message"] ?? "Success");
      }

      return ApiResult.failure(
        concatenateErrorMessages(response.data),
        statusCode: status,
      );
    } on DioException catch (e) {
      final err = await handleError(e);
      return ApiResult.failure(
        "${err.message} - ${err.description}",
        statusCode: err.code,
      );
    } catch (e, stack) {
     // if (kDebugMode) debugPrint('Unexpected error: $e\n$stack');
      return ApiResult.failure("Unexpected error: $e");
    }
  }

  /// ---------------------------
  ///  HTTP Methods
  /// ---------------------------
  Future<ApiResult<T>> get<T>(
      String url, {
        T Function(dynamic body)? parse,
        List<String>? dataKeys,
      }) async {
    final headers = await httpHeader();

    return _sendRequest<T>(
          () => _dio.get(url, options: Options(headers: headers)),
      parse: parse,
      dataKeys: dataKeys,
    );
  }




  Future<ApiResult<T>> post<T>(
      String url, {
        dynamic data,
        T Function(dynamic body)? parse,
        List<String>? dataKeys,
      }) async {
    final headers = await httpHeader();

    return _sendRequest<T>(
          () => _dio.post(
        url,
        data: data,
        options: Options(headers: headers),
      ),
      parse: parse,
      dataKeys: dataKeys,
      saveToken: url == AppConstants.loginUrl,
    );
  }


  Future<ApiResult<T>> patch<T>(
      String url, {
        Map<String, dynamic>? data,
        T Function(dynamic body)? parse,
        List<String>? dataKeys,
      }) async {
    final headers = await httpHeader();

    return _sendRequest<T>(
          () => _dio.patch(
        url,
        data: data,
        options: Options(headers: headers),
      ),
      parse: parse,
      dataKeys: dataKeys,
    );
  }

  Future<ApiResult<T>> delete<T>(
      String url, {
        Map<String, dynamic>? data,
        T Function(dynamic body)? parse,
        List<String>? dataKeys,
      }) async{
    final headers = await httpHeader();
    return _sendRequest<T>(
          () => _dio.delete(
        url,
        data: data,
        options: Options(headers: headers),
      ),
      parse: parse,
      dataKeys: dataKeys,
    );
  }
  Future<ApiResult<Uint8List>> postBytes(
      String url, {
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      final headers = await httpHeader();

      final response = await _dio.post(
        url,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
          responseType: ResponseType.bytes, // 🔥 KEY
        ),
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return ApiResult.success(
          Uint8List.fromList(response.data),
          "Success",
        );
      }

      return ApiResult.failure(
        "Failed",
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      final err = await handleError(e);
      return ApiResult.failure(
        "${err.message} - ${err.description}",
        statusCode: err.code,
      );
    } catch (e) {
      return ApiResult.failure("Unexpected error: $e");
    }
  }

  /// ---------------------------
  ///  Error Handling
  /// ---------------------------
  String concatenateErrorMessages(dynamic errorData) {
    if (errorData is Map<String, dynamic>) {
      if (errorData['message'] != null) return errorData['message'];
      if (errorData['errors'] is Map<String, dynamic>) {
        final errors = errorData['errors'] as Map<String, dynamic>;
        return errors.entries
            .expand(
              (entry) =>
              (entry.value as List<dynamic>).map((e) => e.toString()),
        )
            .join(' ');
      }
    }
    return 'Unknown error occurred';
  }

  Future<ErrorModel> handleError(dynamic error) async {
    final err = ErrorModel();

    if (error is DioException) {
      err.message = error.message ?? "Dio error";
      err.code = error.response?.statusCode ?? 0;
      err.description = switch (error.type) {
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.connectionTimeout => "Request timed out",
        DioExceptionType.cancel => "Request cancelled",
        DioExceptionType.badResponse => "Bad response from server",
        DioExceptionType.connectionError => "Connection error",
        DioExceptionType.badCertificate => "Invalid certificate",
        _ => "Unexpected error",
      };
    } else {
      err.message = error.toString();
    }

    return err;
  }
}

/// ---------------------------
///  Models
/// ---------------------------

class ErrorModel {
  int code;
  String message;
  String description;

  ErrorModel({
    this.code = 0,
    this.message = "Error",
    this.description = "Something went wrong",
  });
}

class ApiResult<T> {
  final T? data;
  final String msg;
  final String error;
  final bool isSuccess;
  final int? statusCode;

  ApiResult.success(this.data, this.msg)
      : error = "",
        statusCode = 200,
        isSuccess = true;

  ApiResult.failure(this.error, {this.statusCode})
      : data = null,
        msg = "",
        isSuccess = false;
}

/*class Pagination {
  final int currentPage;
  final int perPage;
  final int total;
  final String? nextPageUrl;

  Pagination({
    required this.currentPage,
    required this.perPage,
    required this.total,
    this.nextPageUrl,
  });
}*/
