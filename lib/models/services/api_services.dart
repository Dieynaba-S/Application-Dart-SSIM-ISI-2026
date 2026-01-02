import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiServices {
  static getData(String url) async {
    try {
      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        var value = jsonDecode(response.body);
        return value;
      } else {
        throw ("Code : ${response.statusCode} Raison : ${response.reasonPhrase}");
      }
    } catch (e, stackTrace) {
      print("$e $stackTrace");
    }
  }
}
