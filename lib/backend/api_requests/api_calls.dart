import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start FlutterFlow + PDF ApiFlow API Group Code

class FlutterFlowPDFApiFlowAPIGroup {
  static String getBaseUrl() =>
      'https://gw.apixflow.com/api/e48736b11f2c4b36a73239df26ea75a5';
  static Map<String, String> headers = {
    'Authorization':
        'Bearer OWVlYWZmNWZhODg4NmJmMDQxNDVjYWNjYTgwOWMzNWE6ZDgxMDNjYzhiNDQ3OGY2YTM5MjZmYWUzYmUyY2ZiZTY=',
  };
  static GeneratePDFCall generatePDFCall = GeneratePDFCall();
}

class GeneratePDFCall {
  Future<ApiCallResponse> call({
    String? address = '',
    List<String>? itemsList,
    String? created = '',
    String? logo = '',
    double? score,
    String? title = '',
    String? description = '',
    double? duration,
    String? date = '',
  }) async {
    final baseUrl = FlutterFlowPDFApiFlowAPIGroup.getBaseUrl();
    final items = _serializeList(itemsList);

    final ffApiRequestBody = '''
{
  "address": "${escapeStringForJson(address)}",
  "items": [
    {
      "name": "name",
      "Date": "${escapeStringForJson(date)}",
      "score": ${score},
      "title": "${escapeStringForJson(title)}",
      "description": "${escapeStringForJson(description)}",
      "duration": ${duration}
    }
  ],
  "created": "${escapeStringForJson(created)}",
  "logo": "${escapeStringForJson(logo)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Generate PDF',
      apiUrl:
          '${baseUrl}/generate?address=${address}&items=${items}&created=${created}&logo=${logo}',
      callType: ApiCallType.POST,
      headers: {
        'Authorization':
            'Bearer OWVlYWZmNWZhODg4NmJmMDQxNDVjYWNjYTgwOWMzNWE6ZDgxMDNjYzhiNDQ3OGY2YTM5MjZmYWUzYmUyY2ZiZTY=',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End FlutterFlow + PDF ApiFlow API Group Code

class CommentsCall {
  static Future<ApiCallResponse> call({
    int? rating,
    String? comment = '',
  }) async {
    final ffApiRequestBody = '''
{
  "rating": "${rating}",
  "comment": "${comment}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'comments',
      apiUrl: 'https://dummyjson.com/comments',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GeminiCall {
  static Future<ApiCallResponse> call({
    String? apiKey = 'AIzaSyAPHv0RnfG-8GUlI0PCowP-KMH75enPC1I',
    String? prompt = '',
  }) async {
    final ffApiRequestBody = '''
{
  "contents": [
    {
      "parts": [
        {
          "text": "${escapeStringForJson(prompt)}"
        }
      ]
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'gemini',
      apiUrl:
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=AIzaSyAPHv0RnfG-8GUlI0PCowP-KMH75enPC1I',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? responseText(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.candidates[0].content.parts[0].text''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
