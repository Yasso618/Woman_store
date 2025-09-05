import 'dart:developer';

import 'package:ecommerceapp/screens/home/widgets/banner.dart';
import 'package:flutter/material.dart';

class BannerPageView extends StatefulWidget {
  const BannerPageView({super.key});

  @override
  State<BannerPageView> createState() => _BannerPageViewState();
}

class _BannerPageViewState extends State<BannerPageView> {
  final PageController _pageController = PageController();
  int _currentindex = 0;
  List<Bannerr> banner = [
    Bannerr(
      image:
          'https://herafy.net/wp-content/uploads/2023/02/%D8%B4%D9%86%D8%B7%D9%87-%D9%85%D9%86-%D8%A7%D9%84%D9%81%D8%B1%D9%8A%D9%85-%D8%A7%D9%84%D8%A7%D8%B3%D8%AA%D8%A7%D9%86%D9%84%D8%B3-%D8%A7%D8%B3%D8%AA%D9%8A%D8%B1%D8%A7%D8%AF-%D8%B9%D8%B1%D8%B6-%D8%A7%D9%84%D9%81%D8%B1%D9%8A%D9%85-%D9%A2%D9%A0%D8%B3%D9%85-%D8%A8%D8%B9%D8%AF-%D8%A7%D9%84%D8%B4%D8%BA%D9%84-%D9%A2%D9%A8%D8%B3%D9%85-%D9%85%D8%AA%D8%A7%D8%AD%D9%87-%D9%84%D9%84%D8%AA%D9%86%D9%81%D9%8A%D8%B0-%D8%A8%D8%A3%D9%83%D8%AA%D8%B1-%D9%85%D9%86-%D9%A2%D9%A0-%D9%84%D9%88%D9%86-%D8%A7%D9%84%D8%AA%D8%B3%D9%84%D9%8A%D9%85-%D8%AE%D9%84%D8%A7%D9%84-%D8%A7%D8%B3%D8%A8%D9%88%D8%B9%D9%8A%D9%86-%D8%A7%D9%84%D8%B3%D8%B9%D8%B1-%D9%A5%D9%A5%D9%A0%D8%AC-1.jpg',
      title:
          'The beauty of details Distinguish yourself on every occasion with our selections Shop now',
    ),
    Bannerr(
      image:
          'https://pic.i7lm.com/wp-content/uploads/2019/05/%D8%B5%D9%88%D8%B1%D8%A9-%D8%B4%D9%86%D8%B7%D8%A9-%D8%AD%D8%B1%D9%8A%D9%85%D9%89-%D9%83%D8%A8%D9%8A%D8%B1%D8%A9.jpg',
      title: 'High-Quality Material & Modern Look',
    ),
    Bannerr(
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZ8q6Cjp1T5vJoEZxIKIJQpNwJ560GG3Em3g&s',
      title: 'Elegant & Stylish Handbag Set',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      log(_pageController.page!.toInt().toString());
      setState(() {
        _currentindex = _pageController.page!.round();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 204,
          child: PageView(
            controller: _pageController,
            children: List.generate(banner.length, (index) => banner[index]),
          ),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            banner.length,
            (index) => index == _currentindex ? IndcatorActve() : Indecator(),
          ),
        ),
      ],
    );
  }
}

class IndcatorActve extends StatelessWidget {
  const IndcatorActve({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 10,
      width: 30,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        shape: BoxShape.rectangle,
        color: Color(0xff6055D8),
      ),
    );
  }
}

class Indecator extends StatelessWidget {
  const Indecator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 10,
      width: 10,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xffB0AEAE),
      ),
    );
  }
}
