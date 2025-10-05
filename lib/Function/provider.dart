import 'package:flutter/material.dart';

import 'package:popular_people/Model/popular_person.dart';
import 'package:popular_people/Function/network/response.dart';

class ChangeProv extends ChangeNotifier {
  List<Results> popularPeople = [];
  List<bool> pressed = [];
  List<Results> favoritePeople = [];
  void getData() async {
    popularPeople = await getPopularPeople();
    pressed = List.generate(popularPeople.length, (index) => false);
    notifyListeners();
  }

  void setPressed(int index) {
    pressed[index] = !pressed[index];
    if (pressed[index]) {
      favoritePeople.add(popularPeople[index]);
    } else {
      favoritePeople.remove(popularPeople[index]);
    }
    notifyListeners();
  }
}
