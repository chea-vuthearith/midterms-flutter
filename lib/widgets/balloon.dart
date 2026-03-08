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

  double _balloonX = 0;
  double _balloonY = 0;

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

    _controllerFloatUp.addStatusListener((status) {
      print('FloatUp Status: $status');
      if (status == AnimationStatus.completed) {
        setState(() {});
        _controllerRotateDegrees.repeat(reverse: true);
      } else if (status == AnimationStatus.dismissed) {
        setState(() {});
        _controllerRotateDegrees.stop();
        _controllerRotateDegrees.reset();
      }
    });
  }

  @override
  void dispose() {
    _controllerFloatUp.dispose();
    _controllerGrowSize.dispose();
    _controllerRotateDegrees.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double _balloonHeight = MediaQuery.of(context).size.height / 2;
    double _balloonWidth = MediaQuery.of(context).size.height / 3;
    double _balloonBottomLocation =
        MediaQuery.of(context).size.height - _balloonHeight;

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

    return AnimatedBuilder(
      animation: Listenable.merge([
        _animationFloatUp,
        _animationRotateDegrees,
        _animationGrowSize,
      ]),
      builder: (context, child) {
        return Transform.rotate(
          angle:
              _animationRotateDegrees.value * 0.0174533, // Convert to radians
          child: Container(
            margin: EdgeInsets.only(top: _balloonY, left: _balloonX),
            width: _animationGrowSize.value,
            child: child,
          ),
        );
      },
      child: GestureDetector(
        onPanUpdate: (DragUpdateDetails details) {
          setState(() {
            _balloonX = max(details.globalPosition.dx - _balloonWidth / 2, 0);
            _balloonY = max(details.globalPosition.dy - _balloonHeight / 2, 0);
          });
        },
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
                      'lib/assets/images/BeginningGoogleFlutter-Balloon.png',
                      height: _balloonHeight,
                      width: _balloonWidth,
                    ),
                  ),
                ),
              ),
            ),
            Image.asset(
              'lib/assets/images/BeginningGoogleFlutter-Balloon.png',
              height: _balloonHeight,
              width: _balloonWidth,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: _balloonHeight,
                  width: _balloonWidth,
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
