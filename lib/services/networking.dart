import 'package:http/http.dart';
import 'dart:convert';
import 'package:clima_flutter/screens/loading_screen.dart';
import 'package:clima_flutter/services/location.dart';

Location loc = Location();

class Networking {
  Future getData(Uri u) async {
    //)
    Response response = await get(u);

    String data = response.body;
    if (response.statusCode == 200) {
      return jsonDecode(data);
    } else
      print(response.statusCode);
  }
}
