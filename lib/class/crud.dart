// c:\Projects\tqyim_app\lib\class\crud.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:tqyim_app/class/statusrequest.dart';

class Crud {
  Future<Either<StatusRequest, Map>> postData(String linkurl, List<Map<String, dynamic>> data) async {
    if (await checkInternet()) {
      try {
        var response = await http.post(
          Uri.parse(linkurl),
          headers: {
            'Content-Type': 'application/json', // Set the content type to JSON
          },
          body: jsonEncode(data), // Send the JSON string as the body
        );
        print('===${response.statusCode}====');

        if (response.statusCode == 200 || response.statusCode == 201) {
          Map responsebody = jsonDecode(response.body);
          print('===$responsebody====');

          return Right(responsebody);
        } else {
          print('code==========${response.statusCode},==========${response.body}');
          return const Left(StatusRequest.serverfailure);
        }
      } catch (e) {
        print("Error in postData: $e");
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      return const Left(StatusRequest.offlinefailure);
    }
  }

  Future<Either<StatusRequest, dynamic>> getData(String linkurl) async {
    if (await checkInternet()) {
      var response = await http.get(Uri.parse(linkurl));
      print('===${response.statusCode}====');

      if (response.statusCode == 200 || response.statusCode == 201) {
        var responsebody = jsonDecode(response.body);
        print('===$responsebody====');

        return Right(responsebody);
      } else {
        print('code==========${response.statusCode},==========${response.body}');
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      return const Left(StatusRequest.offlinefailure);
    }
  }
}

Future<bool> checkInternet() async {
  try {
    var result = await InternetAddress.lookup("google.com");
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      return true;
    }
  } on SocketException catch (_) {
    print("Error in checkInternet: $_");
    return false;
  }
  return false;
}
