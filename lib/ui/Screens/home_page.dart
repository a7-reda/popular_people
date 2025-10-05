import 'package:flutter/material.dart';
import 'package:popular_people/Function/provider.dart';
import 'package:popular_people/ui/Customs/custom_container.dart';
import 'package:popular_people/Resources/constant_of_app.dart';
import 'package:popular_people/ui/Screens/details_of_people.dart';
import 'package:popular_people/ui/Screens/favorite_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ChangeProv>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.appBarColor,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => const FavoritePage(),
              ));
            },
            icon: Icon(
              Icons.favorite,
              color: AppColor.white,
            ),
          ),
        ],
        title: Text(AppText.title),
        titleTextStyle:
            const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        centerTitle: true,
      ),
      body: provider.popularPeople.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ListView.builder(
                  itemCount: provider.popularPeople.length,
                  itemBuilder: (context, index) {
                    final person = provider.popularPeople[index];

                    return Consumer<ChangeProv>(
                      builder: (context, provider, child) => PopularContainer(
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
                        trailing: IconButton(
                          icon: provider.pressed[index]
                              ? Icon(
                                  Icons.favorite,
                                  color: AppColor.red,
                                )
                              : Icon(
                                  Icons.favorite,
                                  color: AppColor.white,
                                ),
                          onPressed: () {
                            provider.setPressed(index);
                          },
                        ),
                      ),
                    );
                  }),
            ),
    );
  }
}
