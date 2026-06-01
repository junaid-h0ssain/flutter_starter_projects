import 'package:flutter/material.dart';

// ignore: must_be_immutable
class HomePage extends StatelessWidget {
  late double _deviceHeight, _deviceWidth;
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: _deviceHeight,
          width: _deviceWidth,
          padding: EdgeInsets.symmetric(horizontal: _deviceWidth * 0.05),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [_pageTitle(), _bookRideWidget()],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: _astroImageWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _astroImageWidget() {
    return Container(
        height: _deviceHeight * 0.50,
        width: _deviceWidth * 0.65,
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
      "\$MoonShine",
      style: TextStyle(
        color: Colors.white,
        fontSize: 48,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  Widget _dropDown() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: _deviceWidth * 0.02),
      width: _deviceWidth,
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButton(
        underline: Container(),
        dropdownColor: Colors.black54,
        hint: const Text(
          "Select your Astronaut",
          style: TextStyle(color: Colors.white54),
        ),
        style: TextStyle(color: Colors.white, fontSize: 24),
        items: [
          "Hubble Mann",
          "Pebble Girly",
        ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: (_) {},
      ),
    );
  }

  Widget _bookRideWidget() {
    return SizedBox(
      height: _deviceHeight * 0.25,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [_dropDown(), _travellersInformationWidget(), _rideButton()],
      ),
    );
  }

  Widget _travellersInformationWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        DropdownButton(
          underline: Container(),
          dropdownColor: Colors.black54,
          hint: const Text(
            "Select your Astronaut",
            style: TextStyle(color: Colors.white54),
          ),
          style: TextStyle(color: Colors.white, fontSize: 24),
          items: [
            '1',
            '2',
            '3',
            '4',
          ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (_) {},
        ),
        DropdownButton(
          underline: Container(),
          dropdownColor: Colors.black54,
          hint: const Text(
            "Select Class",
            style: TextStyle(color: Colors.white54),
          ),
          style: TextStyle(color: Colors.white, fontSize: 24),
          items: [
            "Economy",
            "Business",
            "First",
            "Private",
          ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (_) {},
        ),
      ],
    );
  }

  Widget _rideButton() {
    return Container(
      margin: EdgeInsets.only(bottom: _deviceHeight * 0.01),
      width: _deviceWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: MaterialButton(
        onPressed: () {},
        child: const Text("Book Ride!", style: TextStyle(color: Colors.black)),
      ),
    );
  }
}
