import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class TreandingSlider extends StatefulWidget {
  const TreandingSlider({super.key});

  @override
  State<TreandingSlider> createState() => _TreandingSliderState();
}

class _TreandingSliderState extends State<TreandingSlider> {
  List data = [];
  Future<void> getTreand() async {
    var response = await get(
      Uri.parse("https://jsonfakery.com/movies/infinite-scroll"),
    );
    var responsebady = jsonDecode(response.body);
    data.addAll(responsebady);
  }

  @override
  void initState() {
    getTreand();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child:
          // هذي تخليك تلف يمين و يسار
          CarouselSlider.builder(
            itemCount: 10,
            options: CarouselOptions(
              height: 340,
              autoPlay: true,
              viewportFraction: 0.80,
              enlargeCenterPage: true,
              pageSnapping: true,
              autoPlayCurve: Curves.fastOutSlowIn,
              autoPlayAnimationDuration: Duration(seconds: 1),
            ),
            itemBuilder: (context, index, pageViewIndex) {
              return Container(
                height: 300,
                width: 300,

                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.network(
                  fit: BoxFit.cover,
                  "https://openskynews.com/wp-content/uploads/2023/08/Fast-Furious-11.jpg",
                ),
              );
            },
          ),
    );
  }
}
