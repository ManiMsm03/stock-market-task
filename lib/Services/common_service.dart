import 'dart:convert';
// ignore: depend_on_referenced_packages
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:stockmarkettask/Utils/color_helper.dart';

import '../widgets/common_elevated_button.dart';


class CommonService{


 static const String apiKey = "R4QUGZWAL3KKLOMS";



  Future<dynamic> getApiCall (name)async {
    try {
      String alphaVantageGetApi = "https://www.alphavantage.co/query?function=GLOBAL_QUOTE&symbol=$name&apikey=$apiKey";
      final response = await get(Uri.parse(alphaVantageGetApi));

      if (kDebugMode) {
        print(response.body);
      }

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        commonSnackBar(jsonDecode(response.body),ColorHelper.red);
      }
    } catch (e) {
      commonSnackBar(e.toString(),ColorHelper.red);
    }
  }


}