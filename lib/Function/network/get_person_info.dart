import 'dart:convert';
import 'package:http/http.dart';
import 'package:popular_people/Model/person.dart';
import 'package:popular_people/Resources/api.dart';


getPeopleInfo(int personId) async {
  try {
    var response = await get(
        Uri.parse(Apis.baseUrl + "3/person/$personId?" + Apis.search));
    if (response.statusCode == 200) {
      var responseBody = jsonDecode(response.body);
      print(responseBody);
     print("==================");
    return PersonDetails.fromJson(responseBody);
    } else {
      throw Exception('Failed to load data');
    }
  } catch (e) {
    print(e);
  }
}
