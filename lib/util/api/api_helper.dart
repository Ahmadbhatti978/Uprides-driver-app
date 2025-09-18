import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

enum Environment { dev, uat, prod }

enum RESTMethod {
  POST,
  PUT,
  DELETE,
  DOWNLOAD,
  GET,
  //SEARCH,
  AUTH,
  PATCH,
}

final Environment currentEnv = Environment.uat;
final bool usePersona = false;

// const String baseUrl_DEV = 'https://4b341d5f1ae4.ngrok-free.app/api/v1/';
// const String host_DEV = '4b341d5f1ae4.ngrok-free.app';
const String baseUrl_DEV = 'https://dev.service.auth.boldrides.com/api/v1/';
const String host_DEV = 'dev.service.auth.boldrides.com';
const String organizationBaseUrl_DEV =
    'https://dev.service.org.boldrides.com/api/v1/';
const String rideServiceBaseUrl_DEV =
    'https://dev.service.ride.boldrides.com/api/v1/';
const String locationBaseUrl_DEV =
    'https://dev.service.location.boldrides.com/api/v1/';
const String chatBaseUrl_DEV = 'https://dev.service.chat.boldrides.com/api/v1/';
const String webSocketBaseUrl_DEV = 'wss://dev.service.auth.boldrides.com';
const String chatWebSocketBaseUrl_DEV = 'wss://dev.service.chat.boldrides.com';
const String locationWebSocketBaseUrl_DEV =
    'wss://dev.service.location.boldrides.com';
const String notificationBaseUrl_DEV =
    'https://dev.service.notification.boldrides.com/api/v1/';

const String baseUrl_UAT = 'https://uat.service.auth.uprides.eu/api/v1/';
const String organizationBaseUrl_UAT =
    'https://uat.service.org.uprides.eu/api/v1/';
const String rideServiceBaseUrl_UAT =
    'https://uat.service.ride.uprides.eu/api/v1/';
const String locationBaseUrl_UAT =
    'https://uat.service.location.uprides.eu/api/v1/';
const String chatBaseUrl_UAT = 'https://uat.service.chat.uprides.eu/api/v1/';
const String host_UAT = 'uat.service.auth.uprides.eu';
const String webSocketBaseUrl_UAT = 'wss://uat.service.auth.uprides.eu';
const String chatWebSocketBaseUrl_UAT = 'wss://uat.service.chat.uprides.eu';
const String locationWebSocketBaseUrl_UAT =
    'wss://uat.service.location.uprides.eu';
const String notificationBaseUrl_UAT =
    'https://uat.service.notification.uprides.eu/api/v1/';

const String baseUrl_PROD = 'https://prod.service.auth.uprides.eu/api/v1/';
const String organizationBaseUrl_PROD =
    'https://prod.service.org.uprides.eu/api/v1/';
const String rideServiceBaseUrl_PROD =
    'https://prod.service.ride.uprides.eu/api/v1/';
const String locationBaseUrl_PROD =
    'https://prod.service.location.uprides.eu/api/v1/';
const String chatBaseUrl_PROD = 'https://prod.service.chat.uprides.eu/api/v1/';
const String host_PROD = 'prod.service.auth.uprides.eu';
const String webSocketBaseUrl_PROD = 'wss://prod.service.auth.uprides.eu';
const String chatWebSocketBaseUrl_PROD = 'wss://prod.service.chat.uprides.eu';
const String locationWebSocketBaseUrl_PROD =
    'wss://prod.service.location.uprides.eu';
const String notificationBaseUrl_PROD =
    'https://prod.service.notification.uprides.eu/api/v1/';

String get baseUrl {
  switch (currentEnv) {
    case Environment.dev:
      return baseUrl_DEV;
    case Environment.uat:
      return baseUrl_UAT;
    case Environment.prod:
      return baseUrl_PROD; // If you plan to add it
  }
}

String get organizationBaseUrl {
  switch (currentEnv) {
    case Environment.dev:
      return organizationBaseUrl_DEV;
    case Environment.uat:
      return organizationBaseUrl_UAT;
    case Environment.prod:
      return organizationBaseUrl_PROD;
  }
}

String get rideServiceBaseUrl {
  switch (currentEnv) {
    case Environment.dev:
      return rideServiceBaseUrl_DEV;
    case Environment.uat:
      return rideServiceBaseUrl_UAT;
    case Environment.prod:
      return rideServiceBaseUrl_PROD;
  }
}

String get locationBaseUrl {
  switch (currentEnv) {
    case Environment.dev:
      return locationBaseUrl_DEV;
    case Environment.uat:
      return locationBaseUrl_UAT;
    case Environment.prod:
      return locationBaseUrl_PROD;
  }
}

String get chatBaseUrl {
  switch (currentEnv) {
    case Environment.dev:
      return chatBaseUrl_DEV;
    case Environment.uat:
      return chatBaseUrl_UAT;
    case Environment.prod:
      return chatBaseUrl_PROD;
  }
}

String get host {
  switch (currentEnv) {
    case Environment.dev:
      return host_DEV;
    case Environment.uat:
      return host_UAT;
    case Environment.prod:
      return host_PROD;
  }
}

String get webSocketBaseUrl {
  switch (currentEnv) {
    case Environment.dev:
      return webSocketBaseUrl_DEV;
    case Environment.uat:
      return webSocketBaseUrl_UAT;
    case Environment.prod:
      return webSocketBaseUrl_PROD;
  }
}

String get chatWebSocketBaseUrl {
  switch (currentEnv) {
    case Environment.dev:
      return chatWebSocketBaseUrl_DEV;
    case Environment.uat:
      return chatWebSocketBaseUrl_UAT;
    case Environment.prod:
      return chatWebSocketBaseUrl_PROD;
  }
}

String get locationWebSocketBaseUrl {
  switch (currentEnv) {
    case Environment.dev:
      return locationWebSocketBaseUrl_DEV;
    case Environment.uat:
      return locationWebSocketBaseUrl_UAT;
    case Environment.prod:
      return locationWebSocketBaseUrl_PROD;
  }
}

String get notificationBaseUrl {
  switch (currentEnv) {
    case Environment.dev:
      return notificationBaseUrl_DEV;
    case Environment.uat:
      return notificationBaseUrl_UAT;
    case Environment.prod:
      return notificationBaseUrl_PROD;
  }
}

const int port = 9090;

class ClientService {
  static Client client = http.Client();
  static String token = '';

  static Future<Response> multipartPost({
    String? path,
    String? fullPath,
    Map<String, dynamic>? fields,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? head,
    List<http.MultipartFile>? files,
    String payloadAsString = '',
    Map<String, dynamic>? payload,
    http.MultipartFile? singleFile,
  }) async {
    final Uri uri;
    if (fullPath != null && fullPath.isNotEmpty) {
      uri = Uri.parse(fullPath);
    } else if (path != null && path.isNotEmpty) {
      uri = Uri.https(host, '/api/v1/$path', queryParameters);
    } else {
      throw Exception('Either fullPath or path must be provided');
    }

    log('Uri is $uri');

    final request = http.MultipartRequest('POST', uri);

    // Merge custom headers with 'lng' language header
    final langData = GetStorage().read('lang');
    final updatedHeaders = <String, String>{
      ...?head,
      'lng': (langData is Map && langData['languageCode'] != null)
          ? langData['languageCode']
          : 'en',
    };
    request.headers.addAll(updatedHeaders);

    // Add form fields
    if (payload != null) {
      payload.forEach((key, value) {
        request.fields[key] = value.toString();
      });
    }

    // Add file(s)
    if (singleFile != null) {
      request.files.add(singleFile);
    } else if (files != null && files.isNotEmpty) {
      request.files.addAll(files);
    }

    log('📋 Headers: ${request.headers}');
    log('📎 Files: ${request.files.map((file) => file.filename).toList()}');

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return response;
  }

  static Future<Response> multipartPut({
    String? path,
    String? fullPath,
    Map<String, dynamic>? fields,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? head,
    List<http.MultipartFile>? files,
    String payloadAsString = '',
    Map<String, dynamic>? payload,
    http.MultipartFile? singleFile,
  }) async {
    final Uri uri;
    if (fullPath != null && fullPath.isNotEmpty) {
      uri = Uri.parse(fullPath);
    } else if (path != null && path.isNotEmpty) {
      uri = Uri.https(host, '/api/v1/$path', queryParameters);
    } else {
      throw Exception('Either fullPath or path must be provided');
    }

    log('Uri is $uri');

    final request = http.MultipartRequest('PUT', uri);

    // Merge headers with lng
    final langData = GetStorage().read('lang');
    final updatedHeaders = <String, String>{
      ...?head,
      'lng': (langData is Map && langData['languageCode'] != null)
          ? langData['languageCode']
          : 'en',
    };
    request.headers.addAll(updatedHeaders);

    // Add fields (payload)
    if (payload != null) {
      payload.forEach((key, value) {
        request.fields[key] = value.toString();
      });
    }

    // Add files
    if (singleFile != null) {
      request.files.add(singleFile);
    } else if (files != null && files.isNotEmpty) {
      request.files.addAll(files);
    }

    log('📋 Request headers: ${request.headers}');
    log('📎 Files: ${request.files.map((file) => file.filename).toList()}');

    // Send request
    final streamedResponse = await request.send();

    // Convert streamed response to Response
    final response = await http.Response.fromStream(streamedResponse);

    return response;
  }

  static Future<Response> get({
    String? path,
    String? fullPath,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? head,
  }) async {
    // Merge custom headers with default and language
    final langData = GetStorage().read('lang');
    final updatedHeaders = <String, String>{
      ...?head,
      'lng': (langData is Map && langData['languageCode'] != null)
          ? langData['languageCode']
          : 'en',
    };

    final uri = fullPath == null
        ? Uri.https(host, '/api/v1/$path', queryParameters)
        : Uri.parse(fullPath);

    final Response response = await client.get(
      uri,
      headers: updatedHeaders,
    );

    log('🌐 GET URI: $uri');
    log('📋 Headers: $updatedHeaders');
    return response;
  }

  static Future<Response> patch({
    String? path,
    String? fullPath,
    required Map<String, dynamic> payload,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? head,
    String payloadAsString = '',
  }) async {
    final langData = GetStorage().read('lang');
    final updatedHeaders = <String, String>{
      ...?head,
      'lng': (langData is Map && langData['languageCode'] != null)
          ? langData['languageCode']
          : 'en',
    };

    Uri uri = fullPath == null
        ? Uri.https(
            host,
            '/api/v1/$path',
            queryParameters
                ?.map((key, value) => MapEntry(key, value.toString())),
          )
        : Uri.parse(fullPath);

    log('🌐 PATCH URI: $uri');
    log('📋 Headers: $updatedHeaders');
    log('📦 Body: ${jsonEncode(payload)}');

    if (payloadAsString.isNotEmpty) {
      return await _call(
        path: path!,
        id: payloadAsString,
        method: RESTMethod.PATCH,
      );
    } else {
      final Response response = await client.patch(
        uri,
        body: jsonEncode(payload),
        headers: updatedHeaders,
      );

      return response;
    }
  }

  static Future<Response> post({
    String? path,
    String? fullPath,
    required Map<String, dynamic> payload,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? head,
    String payloadAsString = '',
  }) async {
    final langData = GetStorage().read('lang');
    final updatedHeaders = <String, String>{
      ...?head,
      'lng': (langData is Map && langData['languageCode'] != null)
          ? langData['languageCode']
          : 'en',
    };

    Uri uri = fullPath == null
        ? Uri.https(
            host,
            '/api/v1/$path',
            queryParameters
                ?.map((key, value) => MapEntry(key, value.toString())),
          )
        : Uri.parse(fullPath);

    log('🌐 POST URI: $uri');
    log('📋 Headers: $updatedHeaders');
    log('📦 Body: ${jsonEncode(payload)}');

    if (payloadAsString.isNotEmpty) {
      return await _call(
        path: path!,
        id: payloadAsString,
        method: RESTMethod.POST,
      );
    } else {
      final Response response = await client.post(
        uri,
        body: jsonEncode(payload),
        headers: updatedHeaders,
      );

      return response;
    }
  }

  static Future<Response> put({
    String? path,
    String? fullPath,
    Map<String, dynamic>? payload,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? head,
    String payloadAsString = '',
  }) async {
    final langData = GetStorage().read('lang');
    final updatedHeaders = <String, String>{
      ...?head,
      'lng': (langData is Map && langData['languageCode'] != null)
          ? langData['languageCode']
          : 'en',
    };

    Uri uri = fullPath == null
        ? Uri.https(
            host,
            '/api/v1/$path',
            queryParameters
                ?.map((key, value) => MapEntry(key, value.toString())),
          )
        : Uri.parse(fullPath);

    log('🌐 PUT URI: $uri');
    log('📋 Headers: $updatedHeaders');
    log('📦 Body: ${jsonEncode(payload)}');

    if (payloadAsString.isNotEmpty) {
      return await _call(
        path: path!,
        id: payloadAsString,
        method: RESTMethod.PUT,
      );
    } else {
      final Response response = await client.put(
        uri,
        body: jsonEncode(payload ?? {}),
        headers: updatedHeaders,
      );

      return response;
    }
  }

  static Future<Response> delete({
    required String path,
    required String id,
  }) async {
    return await _call(path: path, id: id, method: RESTMethod.DELETE);
  }

  static Future<Response> auth({
    required String path,
    required Map<String, dynamic> payload,
  }) async {
    return await _call(path: path, payload: payload, method: RESTMethod.AUTH);
  }

  // static Future<Response> searchQuery({
  //   required String path,
  //   required Map<String, dynamic> query,
  //   required String lang,
  // }) async {
  //   return await _call(path: path, payload: query, lang: lang, method: RESTMethod.SEARCH);
  // }

  static _call(
      {required String path,
      Map<String, dynamic>? payload,
      String? id,
      required RESTMethod method,
      Map<String, dynamic>? query}) async {
    Response response;
    Map<String, String> header = {};
    if (method != RESTMethod.AUTH && token.isNotEmpty) {
      header['Authorization'] = 'Bearer $token';
    }
    header['diago-tag'] = 'fEC3wfDtpr/Gm43hdzFVifLj3IqlLAoXa2W/yyi5Ros=';
    try {
      switch (method) {
        case RESTMethod.GET:
          response = await client.get(
              Uri.https(
                baseUrl,
                '/books/v1/volumes',
                query,
              ),
              headers: header);

          return response;
        case RESTMethod.POST:
          response = await client.post(
              Uri.https(
                baseUrl,
                '/books/v1/volumes',
                query,
              ),
              body: payload,
              headers: header);

          return response;
        case RESTMethod.PATCH:
          response = await client.patch(
            Uri.https(
              baseUrl,
              '/books/v1/volumes',
              query,
            ),
            body: payload,
            headers: header,
          );

          return response;

        case RESTMethod.AUTH:
          response = await client.post(
            Uri.https(
              baseUrl,
              '/books/v1/volumes',
              query,
            ),
            body: payload,
          );

          return response;
        // case RESTMethod.SEARCH:
        //   Map<String, dynamic> queryMap = <String, dynamic>{};
        //   queryMap['query'] = jsonEncode(payload);
        //   if (lang!.isNotEmpty) {
        //     queryMap['locale'] = lang;
        //   }
        //   response = await client.get((apiVersion == _APIVersion.V1 ? url : urlV2) + path,
        //       queryParameters: queryMap, options: Options(headers: header));
        //   return response;
        case RESTMethod.PUT:
          response = await client.put(
              Uri.https(
                baseUrl,
                '/books/v1/volumes',
                query,
              ),
              body: payload,
              headers: header);

          return response;

        case RESTMethod.DELETE:
          response = await client.delete(
              Uri.https(
                baseUrl,
                '/books/v1/volumes',
                query,
              ),
              body: payload,
              headers: header);

          return response;
        case RESTMethod.DOWNLOAD:
          throw Exception('no supported');
      }
    } catch (e) {
      debugPrint(path);
    }
  }
}
