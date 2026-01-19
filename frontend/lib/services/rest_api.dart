import 'dart:convert';

import 'package:frontend/constants/urls.dart';
import 'package:frontend/models/data_model.dart';
import 'package:frontend/repository/auth_local_repository.dart';
import 'package:frontend/services/shared_preferences.dart';
import 'package:http/http.dart';

class Services{
  Services._();

  static final _client = Client();

  //  static Map<String, String> getHeader() {
  //   // LoginData data = LoginData.fromJson(HiveServices.get(HiveBoxes.userBox));

  //   // log(data.token.toString());

  //   return {
  //     'accept': 'application/json',
  //     'Content-Type': 'application/json',
  //     'Authorization': 'Bearer ${data.token}',
  //   };
  // }

    static Uri _uri(
    String baseUrl,
    String unencodedPath, [
    Map<String, dynamic>? queryParameters,
  ]) {
    return Uri.parse(baseUrl).resolve(unencodedPath).replace(
      queryParameters: queryParameters,
    );
  }


  static Future<Data<Map<String,dynamic>>> signup({
    required Map<String,dynamic> body
  }) async {
    try{
    final uri = _uri(Urls.baseUrl, Urls.signup);

    final response = await _client.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );
      final Map<String,dynamic> jsonresponse = json.decode(response.body);
    if(response.statusCode == 201){

      return Data<Map<String,dynamic>>.fromResponse(response).copyWith(
        message:jsonresponse['message'],
        data: Map<String,dynamic>.from(jsonresponse['data']),
      );
    }

    return Data.error(
      message: jsonresponse['message'],
      statusCode: response.statusCode,
    );
    }
    catch(e){
      return Data<Map<String,dynamic>>.fromException(e);
    }
  }
   static Future<Data<Map<String,dynamic>>> login({
    required Map<String,dynamic> body
  }) async {
    try{
    final uri = _uri(Urls.baseUrl, Urls.login);

    final response = await _client.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );
      final Map<String,dynamic> jsonresponse = json.decode(response.body);
    if(response.statusCode == 200){

      return Data<Map<String,dynamic>>.fromResponse(response).copyWith(
        message:jsonresponse['message'],
        data: Map<String,dynamic>.from(jsonresponse['data']),
      );
    }

    return Data.error(
      message: jsonresponse['message'],
      statusCode: response.statusCode,
    );
    }
    catch(e){
      return Data<Map<String,dynamic>>.fromException(e);
    }
  }
   static Future<Data<Map<String,dynamic>>> getUserData() async {
    try{
      final token = await SharedPreferencesService().getToken();
      if(token == null || token.isEmpty){
        return Data.error(message: 'Token not found', statusCode: 401);
      }
      
      // First check if token is valid
      final tokenValidUri = _uri(Urls.baseUrl, Urls.isTokenValid);
      final tokenResponse = await _client.post(
        tokenValidUri,
        headers: {
          'Content-Type': 'application/json',
          'x-auth-token': token,
        },
      );
      
      // Backend returns just true/false (boolean), not a JSON object
      final isTokenValid = json.decode(tokenResponse.body);
      
      if (isTokenValid != true) {
        return Data.error(message: 'Invalid token', statusCode: 401);
      }
      
      // If token is valid, get user data
      final userResponseUri = _uri(Urls.baseUrl, "/auth");
      final userResponse = await _client.get(
        userResponseUri,
        headers: {
          'Content-Type': 'application/json',
          'x-auth-token': token,
        },
      );
      
      if(userResponse.statusCode != 200){
        final errorBody = json.decode(userResponse.body);
        return Data.error(
          message: errorBody['msg'] ?? errorBody['error']?.toString() ?? 'Failed to get user data',
          statusCode: userResponse.statusCode,
        );
      }
      
      // Backend returns user object directly, not wrapped in {message, data}
      final userData = json.decode(userResponse.body) as Map<String, dynamic>;
      return Data<Map<String,dynamic>>.success(
        data: userData,
        statusCode: userResponse.statusCode,
      );
    }
    catch(e){
      final user = await AuthLocalRepository().getUser();
      if(user != null){
        return Data<Map<String,dynamic>>.success(
          data: user.toJson(),
          statusCode: 200,
        );
      }
      return Data.error(message: 'User not found', statusCode: 404);
    }
  }
}