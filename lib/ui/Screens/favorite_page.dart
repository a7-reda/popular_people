import 'package:flutter/material.dart';
import 'package:popular_people/Function/provider.dart';
import 'package:popular_people/ui/Customs/custom_container.dart';
import 'package:popular_people/Resources/constant_of_app.dart';
import 'package:popular_people/ui/Screens/details_of_people.dart';
import 'package:provider/provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ChangeProv>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.appBarColor,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(
            Icons.arrow_back,
            color: AppColor.white,
          ),
        ),
        title: Text(AppText.favoritePageTitle),
        titleTextStyle:
            const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        centerTitle: true,
      ),
      body: provider.favoritePeople.isEmpty
          ? Center(
              child: Text(
              AppText.contant,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ))
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ListView.builder(
                itemCount: provider.favoritePeople.length,
                itemBuilder: (context, index) {
                  final person = provider.favoritePeople[index];

                  return PopularContainer(
                    title: person.name!,
                    subtitle: "Department: " + person.knownForDepartment!,
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => Details(
                          id: person.id!,
                          name: person.name!,
                        ),
                      ));
                    },
                  );
                },
              ),
            ),
    );
  }
}
