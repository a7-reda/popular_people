import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:popular_people/Model/person.dart';
import 'package:popular_people/Resources/constant_of_app.dart';
import 'package:popular_people/Function/network/get_person_info.dart';
import 'package:popular_people/ui/Screens/image_review.dart';

class Details extends StatefulWidget {
  final int id;
  final String name;
  const Details({super.key, required this.id, required this.name});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  PersonDetails person = PersonDetails();
  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    person = await getPeopleInfo(widget.id);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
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
        title: Text(widget.name),
        titleTextStyle:
            const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        centerTitle: true,
      ),
      body: person.image == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  InkWell(
                    splashColor: AppColor.containerColor,
                    borderRadius: BorderRadius.circular(50),
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => ImageReview(
                                personId: widget.id,
                              )));
                    },
                    child: Container(
                      width: 300,
                      height: 200,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      child: CachedNetworkImage(
                        imageUrl: AppText.imageBaseUrl + person.image!,
                        placeholder: (context, url) => Center(
                          child: CircularProgressIndicator(),
                        ),
                        errorWidget: (context, url, error) => Icon(
                          Icons.error,
                        ),
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                  ),
                  Container(
                    width: double.maxFinite,
                    height: 400,
                    margin: const EdgeInsets.only(top: 60),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColor.containerColor),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            person.birthday == null
                                ? "Birthday: Not Found"
                                : "Birthday: ${person.birthday}",
                            style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                                color: AppColor.white),
                          ),
                          Text(
                            person.popularity == null
                                ? "Popularity: Not Found"
                                : "Popularity: ${person.popularity}",
                            style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                                color: AppColor.white),
                          ),
                          Text(
                            person.knownAs == null
                                ? "Real Name: Not Found"
                                : "Real Name: ${person.knownAs}",
                            style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                                color: AppColor.white),
                          ),
                          Text(
                            person.biography == null || person.biography == ""
                                ? "Details: Not Found"
                                : "Details: ${person.biography}",
                            style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                                color: AppColor.white),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
    );
  }
}
