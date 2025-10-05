import 'dart:convert';
import 'package:http/http.dart';
import 'package:popular_people/Model/popular_person.dart';
import 'package:popular_people/Resources/api.dart';

Future<List<Results>> getPopularPeople() async {
  try {
    var response = await get(Uri.parse(Apis.baseUrl + Apis.popular));
    if (response.statusCode == 200) {
      var responseBody = jsonDecode(response.body);

      print("==================");
      print(responseBody);

      List resultsJson = responseBody["results"];

      List<Results> people =
          resultsJson.map((item) => Results.fromJson(item)).toList();

      return people;
    } else {
      throw Exception('Failed to load data');
    }
  } catch (e) {
    print(e);
    return [];
  }
}




