import 'dart:convert';

// import 'package:Smart2Go/Services/api_client.dart';
// import 'package:Smart2Go/Utilities/AppConstants/app_constants.dart';

class ErrorResponse {
  String? code;
  String? key;
  // String? message;
  String? error;
  String? description;
  String? txID;
  String? callingURL;
  ErrorResponse(
      {this.code, this.key, this.error, this.description, this.txID, this.callingURL});


  factory ErrorResponse.fromJson(Map<String, dynamic> json) {
    return ErrorResponse(
      // code: json[CODE],
      // key: json[TIME_STAMP],
      // error: json[MESSAGE],
      // // error: json[ERROR],
      // txID: json[TXID],
    );
  }
}

ErrorResponse errorResponseFromJson(String str) {
  final jsonData = json.decode(str);
  return ErrorResponse.fromJson(jsonData);
}


class NotAcceptableErrorResponse {
  String? errorMessage;
  String? errorCode;

  NotAcceptableErrorResponse({this.errorMessage, this.errorCode});

  factory NotAcceptableErrorResponse.fromJson(Map<String, dynamic> json) {
    return NotAcceptableErrorResponse(
      errorMessage: json['errorMessage'],
      errorCode: json['errorCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'errorMessage': errorMessage,
      'errorCode': errorCode,
    };
  }

  @override
  String toString() => errorMessage ?? 'Unknown error';
}

// Function to convert JSON string to ErrorResponse object
NotAcceptableErrorResponse notAcceptableErrorResponseFromJson(Map<String, dynamic> jsonData) {
  return NotAcceptableErrorResponse.fromJson(jsonData);
}


