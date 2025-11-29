import 'dart:convert';

import 'package:http/http.dart' as http;

class InfoService {
  Future<List<dynamic>> fetchData() async {
    final url = Uri.parse("https://rickandmortyapi.com/api");
    final response = await http.get(url);

    if (response.statusCode == 200){
      return jsonDecode(response.body);
    }
    else {
      throw Exception(response.statusCode);
    }
  }
}