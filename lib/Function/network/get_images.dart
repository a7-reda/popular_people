import 'dart:convert';

import 'package:http/http.dart';
import 'package:popular_people/Resources/api.dart';

getPeopleImages(int personId) async {
  try {
    var response = await get(
        Uri.parse(Apis.baseUrl + "3/person/$personId/images?" + Apis.search));
    if (response.statusCode == 200) {
      var responseBody = jsonDecode(response.body);

      List images = responseBody["profiles"];

      print(images);

      return images;
    } else {
      throw Exception('Failed to load data');
    }
  } catch (e) {
    print(e);
  }
}
