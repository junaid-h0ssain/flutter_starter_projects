import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(body: _pageTitle());
  }

  Widget _astroImageWidget() {
    return Container(
      //   height: _deviceHeight * 0.50,
      //   width: _deviceWidth * 0.65,
      decoration: const BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage("assets/astro_moon.png"),
        ),
      ),
    );
  }

  Widget _pageTitle() {
    return const Text(
      "MoonShine",
      style: TextStyle(
        color: Colors.white,
        fontSize: 48,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}
