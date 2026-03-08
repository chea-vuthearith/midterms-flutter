import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class AnimatedBalloonWidget extends StatefulWidget {
  @override
  _AnimatedBalloonWidgetState createState() => _AnimatedBalloonWidgetState();
}

class _AnimatedBalloonWidgetState extends State<AnimatedBalloonWidget>
    with TickerProviderStateMixin {
  late AnimationController _controllerGrowSize;
  late Animation<double> _animationGrowSize;

  late AnimationController _controllerFloatUp;
  late Animation<double> _animationFloatUp;

  late AnimationController _controllerRotateDegrees;
  late Animation<double> _animationRotateDegrees;

  late AnimationController _controllerPulse;
  late Animation<double> _animationPulse;

  @override
  void initState() {
    super.initState();
    _controllerFloatUp = AnimationController(
      duration: Duration(seconds: 8),
      vsync: this,
    );
    _controllerGrowSize = AnimationController(
      duration: Duration(seconds: 4),
      vsync: this,
    );
    _controllerRotateDegrees = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _controllerPulse = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );

    _controllerRotateDegrees.repeat(reverse: true);
    _controllerPulse.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controllerFloatUp.dispose();
    _controllerGrowSize.dispose();
    _controllerRotateDegrees.dispose();
    _controllerPulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double _balloonWidth = screenHeight / 3;
    double _balloonBottomLocation = MediaQuery.of(context).size.height * 0.6;

    _animationRotateDegrees = Tween(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(
        parent: _controllerRotateDegrees,
        curve: Curves.easeInOut,
      ),
    );

    _animationFloatUp = Tween(begin: _balloonBottomLocation, end: 0.0).animate(
      CurvedAnimation(
        parent: _controllerFloatUp,
        curve: Curves.easeOut,
        reverseCurve: Curves.bounceIn,
      ),
    );

    _animationGrowSize = Tween(begin: 50.0, end: _balloonWidth).animate(
      CurvedAnimation(
        parent: _controllerGrowSize,
        curve: Curves.elasticOut,
        reverseCurve: Curves.easeInExpo,
      ),
    );

    _animationPulse = Tween(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controllerPulse, curve: Curves.bounceInOut),
    );

    return AnimatedBuilder(
      animation: Listenable.merge([
        _animationFloatUp,
        _animationRotateDegrees,
        _animationGrowSize,
      ]),
      builder: (context, child) {
        return Container(
          margin: EdgeInsets.only(top: _animationFloatUp.value),
          width: _animationGrowSize.value * _animationPulse.value,
          child: Transform.rotate(
            angle:
                _animationRotateDegrees.value * 0.0174533, // Convert to radians
            child: child,
          ),
        );
      },
      child: GestureDetector(
        onTap: () {
          if (_controllerFloatUp.isCompleted) {
            _controllerFloatUp.reverse();
            _controllerGrowSize.reverse();
          } else if (!_controllerFloatUp.isAnimating) {
            _controllerFloatUp.forward();
            _controllerGrowSize.forward();
          }
        },
        child: Stack(
          children: [
            Opacity(
              opacity: 0.6,
              child: Positioned(
                left: 10,
                top: 10,
                child: ImageFiltered(
                  imageFilter: ui.ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: ColorFiltered(
                    colorFilter: const ColorFilter.mode(
                      Colors.black,
                      BlendMode.srcIn,
                    ),
                    child: Image.asset(
                      'assets/images/Blue_Dotted_Balloon_PNG_Clipart.png',
                    ),
                  ),
                ),
              ),
            ),
            Image.asset(
              'assets/images/Blue_Dotted_Balloon_PNG_Clipart.png',
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.blue,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error, color: Colors.white),
                        Text(
                          'Image not found',
                          style: TextStyle(color: Colors.white),
                        ),
                        Text(
                          'Check assets path',
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
