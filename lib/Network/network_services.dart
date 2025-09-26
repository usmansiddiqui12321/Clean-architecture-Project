import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:clean_architecture_project/Services/local_storage.dart';
import 'package:clean_architecture_project/Utils/utils.dart';
import 'package:get/state_manager.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart' as http_parser;

class NetworkApiService extends GetxService {
  ///* Retrieves the authorization token from local storage.
  String _getToken() {
    Utils.logInfo('Retrieving authorization token', name: 'NetworkApiService');
    return "Bearer ${LocalStorage.getAccessToken() ?? ""}";
  }

  /// Default headers for all requests.
  Map<String, String> _defaultHeaders() {
    Utils.logInfo('Creating default headers for request',
        name: 'NetworkApiService');
    return {
      'Content-Type': 'application/json',
      'Authorization': _getToken(),
      'auth_token':
          "ab6410c710c7ce43c36e37084a4b5205b0e1608477336023a8520c9f104398f9" //! Guest Mode
    };
  }

  /// Logs detailed response information for debugging purposes.
  void _logResponse(http.Response response) {
    final statusCode = response.statusCode;
    final requestMethod = response.request?.method ?? 'UNKNOWN';
    final requestUrl = response.request?.url.toString() ?? 'UNKNOWN';

    if (statusCode >= 200 && statusCode < 300) {
      Utils.logSuccess("[${requestMethod}] Request URL: ${requestUrl}",
          name: "NetworkApiService");
      Utils.logSuccess("Status Code: ${statusCode}", name: "NetworkApiService");
    } else {
      Utils.logError("[${requestMethod}] Request URL: ${requestUrl}",
          name: "NetworkApiService");
      Utils.logError("Status Code: ${statusCode}", name: "NetworkApiService");
    }

    Utils.logInfo("Response Headers: ${response.headers}",
        name: "NetworkApiService");

    // Log response body with appropriate color based on status code
    if (statusCode >= 200 && statusCode < 300) {
      Utils.logSuccess("Response Body: ${response.body}",
          name: "NetworkApiService");
    } else {
      Utils.logError("Response Body: ${response.body}",
          name: "NetworkApiService");
    }
  }

  /// Handles HTTP responses and processes JSON data or throws appropriate exceptions.
  dynamic _processResponse(http.Response response) {
    Utils.logInfo(
        "Processing response with status code: ${response.statusCode}",
        name: "NetworkApiService");

    try {
      final responseJson = jsonDecode(response.body);

      switch (response.statusCode) {
        case 200:
        case 201:
          Utils.logSuccess(
              "Request successful with status: ${response.statusCode}",
              name: "NetworkApiService");
          return responseJson;
        case 400:
          Utils.logError(
              "Bad Request: ${responseJson['message'] ?? 'No message'}",
              name: "NetworkApiService");
          throw Exception(responseJson['message'] ?? "Bad Request");
        case 401:
          Utils.logError(
              "Unauthorized: ${responseJson['message'] ?? 'No message'}",
              name: "NetworkApiService");
          throw Exception(responseJson['message'] ?? "Unauthorized");
        case 403:
          Utils.logError(
              "Forbidden: ${responseJson['message'] ?? 'No message'}",
              name: "NetworkApiService");
          throw Exception(responseJson['message'] ?? "Forbidden");
        case 404:
          Utils.logError(
              "Not Found: ${responseJson['message'] ?? 'No message'}",
              name: "NetworkApiService");
          throw Exception(responseJson['message'] ?? "Not Found");
        case 409:
          Utils.logError("Conflict: ${responseJson['message'] ?? 'No message'}",
              name: "NetworkApiService");
          throw Exception(responseJson['message'] ?? "Conflict");
        case 429:
          Utils.logError(
              "Too Many Requests: ${responseJson['message'] ?? 'No message'}",
              name: "NetworkApiService");
          throw Exception(responseJson['message'] ?? "Too Many Requests");
        case 500:
          Utils.logError(
              "Internal Server Error: ${responseJson['message'] ?? 'No message'}",
              name: "NetworkApiService");
          throw Exception(responseJson['message'] ?? "Internal Server Error");
        case 503:
          Utils.logError(
              "Service Unavailable: ${responseJson['message'] ?? 'No message'}",
              name: "NetworkApiService");
          throw Exception(responseJson['message'] ?? "Service Unavailable");
        default:
          Utils.logError("Unhandled Status Code: ${response.statusCode}",
              name: "NetworkApiService");
          throw Exception("Unhandled Status Code: ${response.statusCode}");
      }
    } catch (e) {
      if (e is FormatException) {
        Utils.logError("Failed to parse response body as JSON: ${e.message}",
            name: "NetworkApiService");
        throw Exception("Invalid response format");
      }
      rethrow;
    }
  }

  /// Centralized method to send requests and handle common exceptions.
  Future<dynamic> _sendRequest(
      Future<http.Response> Function() requestFunc) async {
    try {
      Utils.logInfo("Sending network request", name: "NetworkApiService");
      final response = await requestFunc();
      _logResponse(response);
      return _processResponse(response);
    } on SocketException {
      Utils.logError("SocketException: No Internet Connection",
          name: "NetworkApiService");
      throw const SocketException("No Internet Connection");
    } on TimeoutException {
      Utils.logError("TimeoutException: Request timed out",
          name: "NetworkApiService");
      throw TimeoutException("Request timed out");
    } catch (e) {
      Utils.logError("Exception during request: $e", name: "NetworkApiService");
      rethrow;
    }
  }

  /// Generic HTTP methods for GET, POST, PUT, DELETE requests.
  Future<dynamic> get(String url, {Map<String, dynamic>? params}) async {
    Utils.logInfo("Preparing GET request to: $url", name: "NetworkApiService");
    if (params != null) {
      Utils.logInfo("With query parameters: $params",
          name: "NetworkApiService");
    }

    final uri = Uri.parse(url).replace(queryParameters: params);
    return _sendRequest(() => http.get(uri, headers: _defaultHeaders()));
  }

  Future<dynamic> post(String url, dynamic data) async {
    Utils.logInfo("Preparing POST request to: $url", name: "NetworkApiService");
    Utils.logInfo("Request payload: $data", name: "NetworkApiService");

    return _sendRequest(() => http.post(
          Uri.parse(url),
          headers: _defaultHeaders(),
          body: jsonEncode(data),
        ));
  }

  Future<dynamic> put(String url, dynamic data) async {
    Utils.logInfo("Preparing PUT request to: $url", name: "NetworkApiService");
    Utils.logInfo("Request payload: $data", name: "NetworkApiService");

    return _sendRequest(() => http.put(
          Uri.parse(url),
          headers: _defaultHeaders(),
          body: jsonEncode(data),
        ));
  }

  Future<dynamic> patch(String url, dynamic data) async {
    Utils.logInfo("Preparing PATCH request to: $url",
        name: "NetworkApiService");
    Utils.logInfo("Request payload: $data", name: "NetworkApiService");

    return _sendRequest(() => http.patch(
          Uri.parse(url),
          headers: _defaultHeaders(),
          body: jsonEncode(data),
        ));
  }

  Future<dynamic> delete(String url) async {
    Utils.logInfo("Preparing DELETE request to: $url",
        name: "NetworkApiService");

    return _sendRequest(
        () => http.delete(Uri.parse(url), headers: _defaultHeaders()));
  }

  /// Multipart POST request
  Future<dynamic> postMultipart({
    required String url,
    required Map<String, dynamic> fields,
    required Map<String, List<File>> files,
    Map<String, String>? headers,
  }) async {
    Utils.logInfo("Preparing POST multipart request to: $url",
        name: "NetworkApiService");
    return sendMultipart('POST', url, fields, files);
  }

  //Post Multipart Request
  Future<dynamic> putMultipart({
    required String url,
    required Map<String, dynamic> fields,
    required Map<String, List<File>> files,
    Map<String, String>? headers,
  }) async {
    Utils.logInfo("Preparing PUT multipart request to: $url",
        name: "NetworkApiService");
    return sendMultipart('PUT', url, fields, files);
  }

  Future<dynamic> patchMultipart({
    required String url,
    required Map<String, dynamic> fields,
    required Map<String, List<File>> files,
    Map<String, String>? headers,
  }) async {
    Utils.logInfo("Preparing PATCH multipart request to: $url",
        name: "NetworkApiService");
    return sendMultipart('PATCH', url, fields, files);
  }

  /// Handles multipart requests for both POST and PUT methods.
  Future<dynamic> sendMultipart(
    String method,
    String url,
    Map<String, dynamic> fields,
    Map<String, List<File>> files,
  ) async {
    Utils.logInfo("Setting up $method multipart request to: $url",
        name: "NetworkApiService");

    final request = http.MultipartRequest(method, Uri.parse(url))
      ..headers.addAll(_defaultHeaders());

    Utils.logInfo("Multipart request fields: $fields",
        name: "NetworkApiService");
    Utils.logInfo(
        "Multipart request files count: ${files.entries.fold(0, (sum, entry) => sum + entry.value.length)}",
        name: "NetworkApiService");

    // Add form fields to the request
    fields.forEach((key, value) {
      if (value is List && key.endsWith('[]')) {
        final newKey = key.replaceFirst('[]', '');
        for (var i = 0; i < value.length; i++) {
          request.fields["$newKey[$i]"] = value[i].toString();
          Utils.logInfo("Added array field: $newKey[$i] = ${value[i]}",
              name: "NetworkApiService");
        }
      } else {
        request.fields[key] = value.toString();
        Utils.logInfo("Added field: $key = $value", name: "NetworkApiService");
      }
    });

    // Add files to the request
    for (var entry in files.entries) {
      Utils.logInfo(
          "Processing ${entry.value.length} files for field: ${entry.key}",
          name: "NetworkApiService");

      for (var file in entry.value) {
        try {
          final fileStream = http.ByteStream(file.openRead());
          final length = await file.length();
          final fileExtension = file.path.split('.').last;
          final fileName = file.path.split('/').last;
          final contentType = _getContentType(fileExtension);

          Utils.logInfo(
              "Adding file: $fileName, size: $length bytes, type: ${contentType.mimeType}",
              name: "NetworkApiService");

          final multipartFile = http.MultipartFile(
            entry.key,
            fileStream,
            length,
            filename: fileName,
            contentType: contentType,
          );
          request.files.add(multipartFile);
          Utils.logSuccess("Successfully added file: $fileName",
              name: "NetworkApiService");
        } catch (e) {
          Utils.logError("Failed to add file ${file.path}: $e",
              name: "NetworkApiService");
          rethrow;
        }
      }
    }

    Utils.logInfo(
        "Multipart request prepared with ${request.fields.length} fields and ${request.files.length} files",
        name: "NetworkApiService");

    return _sendRequest(() => request.send().then((streamedResponse) {
          Utils.logSuccess(
              "Multipart request sent and stream response received",
              name: "NetworkApiService");
          return http.Response.fromStream(streamedResponse);
        }));
  }

  /// Determines the content type based on the file extension.
  http_parser.MediaType _getContentType(String extension) {
    Utils.logInfo("Determining content type for extension: $extension",
        name: "NetworkApiService");

    final mediaMap = {
      'video': ['mp4', 'mov', 'avi', 'wmv'],
      'image': ['jpg', 'jpeg', 'png', 'gif', 'bmp'],
      'audio': ['mp3', 'wav', 'ogg', 'aac'],
      'document': ['pdf', 'doc', 'docx', 'txt', 'rtf'],
    };

    for (var entry in mediaMap.entries) {
      if (entry.value.contains(extension.toLowerCase())) {
        Utils.logSuccess("Content type detmerined: ${entry.key}/$extension",
            name: "NetworkApiService");
        return http_parser.MediaType(entry.key, extension);
      }
    }

    Utils.logInfo("Using default content type for extension: $extension",
        name: "NetworkApiService");
    return http_parser.MediaType("application", "octet-stream");
  }
}
 