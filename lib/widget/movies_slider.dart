import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:movies_app/details_screen.dart';
import 'package:movies_app/video_screen.dart';
import 'package:movies_app/widget/text.dart';

class MoviesSlider extends StatefulWidget {
  const MoviesSlider({super.key});

  @override
  State<MoviesSlider> createState() => _MoviesSliderState();
}

class _MoviesSliderState extends State<MoviesSlider> {
  List data = [];

  Future<void> getMovies() async {
    try {
      var response = await http.get(
        Uri.parse("https://jsonfakery.com/movies/infinite-scroll"),
      );
      var responseBody = jsonDecode(response.body);
      data.addAll(responseBody["data"]);
      if (kDebugMode) {
        print(response.body);
      }
      setState(() {});
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching movies: $e");
      }
    }
  }

  @override
  void initState() {
    super.initState();
    getMovies();
  }

  @override
  Widget build(BuildContext context) {
    // أبعاد الشاشة
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    // ضبط القيم بناءً على حجم الشاشة
    double imageWidth = width * 0.4; // 40% من عرض الشاشة
    double imageHeight = height * 0.25; // 25% من ارتفاع الشاشة
    double spacing = width * 0.03; // مسافة بين العناصرF
    double textSize = width < 400 ? 12 : 16; // حجم الخط للجوال والتابلت

    return SizedBox(
      height: imageHeight + 150,
      child: Padding(
        padding: EdgeInsets.all(spacing),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: data.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing),
              child: InkWell(
                onTap: () {
                  // this static

                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ShowDetailPage()),
                  );

                  // this is real data
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) =>
                  //         NetflixDetailsPage(movie: data[index]),
                  //   ),
                  // );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.network(
                        "${data[index]['poster_path']}",
                        width: imageWidth,
                        height: imageHeight,
                        fit: BoxFit.cover,
                      ),
                      //Gap(spacing),
                      SizedBox(height: 50),
                      SizedBox(
                        width: imageWidth,
                        child: Text(
                          "${data[index]['original_title']}".toUpperCase(),
                          style: TextStyle(
                            fontSize: textSize,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          TextWidget(
                            text: "Rate",
                            size: 16,
                            color: Colors.yellow,
                          ),
                          SizedBox(width: 100),
                          TextWidget(
                            text: "${data[index]["vote_average"]}",
                            size: 16,
                            color: Colors.yellow,
                          ),
                          // Text("${data[index]["vote_average"]} ", ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
