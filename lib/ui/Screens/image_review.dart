import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:insta_image_viewer/insta_image_viewer.dart';
import 'package:popular_people/Resources/constant_of_app.dart';
import 'package:popular_people/Function/network/download_images.dart';
import 'package:popular_people/Function/network/get_images.dart';

class ImageReview extends StatefulWidget {
  final int personId;
  const ImageReview({super.key, required this.personId});

  @override
  State<ImageReview> createState() => _ImageReviewState();
}

class _ImageReviewState extends State<ImageReview> {
  List images = [];
  String? image;

  @override
  initState() {
    super.initState();
    getImages();
  }

  getImages() async {
    images = await getPeopleImages(widget.personId);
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
          actions: [
            IconButton(
              onPressed: () {
                downloadImage(context, AppText.imageBaseUrl + image!);
              },
              icon: const Icon(
                Icons.download,
              ),
              color: AppColor.white,
            )
          ],
          title: Text(AppText.review),
          titleTextStyle:
              const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          centerTitle: true,
        ),
        body: images.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: images.length,
                itemBuilder: (context, index) {
                  image = images[index]["file_path"];

                  return Center(
                    child: InstaImageViewer(
                      child: CachedNetworkImage(
                        imageUrl: AppText.imageBaseUrl + image!,
                        placeholder: (context, url) =>
                            const CircularProgressIndicator(),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ));
  }
}
