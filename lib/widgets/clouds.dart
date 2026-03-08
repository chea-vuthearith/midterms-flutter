import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AnimatedCloudsWidget extends StatefulWidget {
  @override
  _AnimatedCloudsWidgetState createState() => _AnimatedCloudsWidgetState();
}

class _AnimatedCloudsWidgetState extends State<AnimatedCloudsWidget>
    with TickerProviderStateMixin {
  late AnimationController _controllerMove;
  late Animation<double> _animationMove;

  @override
  void initState() {
    super.initState();
    _controllerMove = AnimationController(
      duration: Duration(seconds: 8),
      vsync: this,
    );
    _controllerMove.repeat();
  }

  @override
  void dispose() {
    _controllerMove.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double _cloudsHeight = MediaQuery.of(context).size.height;
    double _cloudsWidth = MediaQuery.of(context).size.height;

    _animationMove = Tween(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controllerMove, curve: Curves.easeOut));

    return AnimatedBuilder(
      animation: Listenable.merge([_animationMove]),
      builder: (context, child) {
        return Container(
          margin: EdgeInsets.only(left: _animationMove.value),
          child: child,
        );
      },
      child: Image.asset(
        'lib/assets/images/Cartoon_Clouds_Set_Transparent_PNG_Clip_Art_Image.png',
        height: _cloudsHeight,
        width: _cloudsWidth,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: _cloudsHeight,
            width: _cloudsWidth,
            color: Colors.blue,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, color: Colors.white),
                  Text('$error', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
