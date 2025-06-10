import 'package:flutter/material.dart';

class Logo extends StatefulWidget {
  @override
  _LogoState createState() => _LogoState();
}

class _LogoState extends State<Logo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _xSizeAnimation;
  late Animation<double> _oSizeAnimation;

  @override
  void initState() {
    super.initState();

    // Animation controller for size transitions
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
      reverseDuration: Duration(seconds: 1),
    )..addListener(() {
      setState(() {}); // To trigger UI rebuild on animation updates
    });

    // Size animation for X, animates between 100 and 150
    _xSizeAnimation = Tween<double>(begin: 100.0, end: 150.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Size animation for O, animates between 100 and 150 but in reverse
    _oSizeAnimation = Tween<double>(begin: 150.0, end: 100.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Start the animation loop
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // "X" with dynamic size
          Container(
            color: Colors.black,
            width: _xSizeAnimation.value*2.5,
            height: _xSizeAnimation.value,
            child: Center(
              child: Text(
                "Play",
                style: TextStyle(
                  fontSize: _xSizeAnimation.value*0.7, // Dynamically change font size
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Container(
            color: Colors.blue,
            width: _oSizeAnimation.value*2.5,
            height: _oSizeAnimation.value,
            child: Center(
              child: Text(
                "NOW!",
                style: TextStyle(
                  fontSize: _oSizeAnimation.value*0.7, // Dynamically change font size
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
