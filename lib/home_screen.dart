import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart';
import 'package:movies_app/widget/movies_slider.dart';
import 'package:movies_app/widget/screach.dart';
import 'package:movies_app/widget/text.dart';
import 'package:movies_app/widget/treanding_slide.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List data = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Screach()),
                );
              },
              icon: Icon(Icons.search, size: 35),
            ),
          ),
        ],
        backgroundColor: Colors.transparent,
        title: Image.asset(
          "asstes/flutflix.png",
          height: 40,
          fit: BoxFit.fill,
          filterQuality: FilterQuality.high,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(size: 22, text: "Treand Movies"),
              Gap(10),
              TreandingSlider(),
              Gap(50),
              TextWidget(text: "Top rated movies ", size: 25),
              MoviesSlider(),
              SizedBox(height: 10),
              TextWidget(text: "Upcoming movies ", size: 25),
              MoviesSlider(),

              ElevatedButton(
                onPressed: () async {
                  var response = await get(
                    Uri.parse("https://jsonfakery.com/movies/infinite-scroll"),
                  );
                  var responsebody = jsonDecode(response.body);
                  data.addAll(responsebody["data"]);
                  if (kDebugMode) {
                    print(response.body);
                  }
                  setState(() {});
                },
                child: Text("SEND"),
              ),

              ...List.generate(
                data.length,
                (index) => Card(
                  child: ListTile(
                    title: Text("${data[index]["original_title"]}"),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
