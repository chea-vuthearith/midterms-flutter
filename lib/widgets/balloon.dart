import 'dart:ui' as ui;
import 'package:flutter/material.dart';

class AnimatedBalloonWidget extends StatefulWidget {
  final VoidCallback? onTap;
  final Duration floatDuration;
  final Duration growDuration;
  final Duration rotateDuration;
  final Duration pulseDuration;
  final Duration flyAwayDuration;
  final double startingX;
  final double balloonSize; 
  final String imagePath;

  const AnimatedBalloonWidget({
    super.key,
    this.onTap,
    this.floatDuration = const Duration(seconds: 8),
    this.growDuration = const Duration(seconds: 4),
    this.rotateDuration = const Duration(seconds: 2),
    this.pulseDuration = const Duration(milliseconds: 500),
    this.flyAwayDuration = const Duration(seconds: 3),
    this.startingX = 0,
    this.balloonSize = 1.0,
    this.imagePath = 'assets/images/Blue_Dotted_Balloon_PNG_Clipart.png',
  });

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

  late AnimationController _controllerFlyAway;
  late Animation<double> _animationFlyAway;

  double _balloonX = 0;
  double _balloonY = 0;

  @override
  void initState() {
    super.initState();
    _controllerFloatUp = AnimationController(
      duration: widget.floatDuration,
      vsync: this,
    );
    _controllerGrowSize = AnimationController(
      duration: widget.growDuration,
      vsync: this,
    );
    _controllerRotateDegrees = AnimationController(
      duration: widget.rotateDuration,
      vsync: this,
    );

    _controllerPulse = AnimationController(
      duration: widget.pulseDuration,
      vsync: this,
    );

    _controllerFlyAway = AnimationController(
      duration: widget.flyAwayDuration,
      vsync: this,
    );

    _controllerFloatUp.addStatusListener((status) {
      if (status == AnimationStatus.forward) {
    _controllerRotateDegrees.repeat(reverse: true);
      }
      if (status == AnimationStatus.reverse || status == AnimationStatus.dismissed) {
        _controllerRotateDegrees.stop();
        _controllerRotateDegrees.reset();
      }
      if (status == AnimationStatus.completed) {
        _controllerFlyAway.forward();
      }
    });

    _controllerPulse.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controllerFloatUp.dispose();
    _controllerGrowSize.dispose();
    _controllerRotateDegrees.dispose();
    _controllerPulse.dispose();
    _controllerFlyAway.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double _balloonWidth = (screenHeight / 3) * widget.balloonSize;
    double _balloonBottomLocation = MediaQuery.of(context).size.height * 0.6;

    if (_balloonX == 0 || _balloonY == 0) {
      _balloonX = widget.startingX != 0
          ? widget.startingX
          : (screenWidth - _balloonWidth) / 2;
      _balloonY = _balloonBottomLocation;
    }

    _animationRotateDegrees = Tween(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(
        parent: _controllerRotateDegrees,
        curve: Curves.easeInOut,
      ),
    );

    _animationFloatUp =
        Tween(
          begin: 0.0,
          end: -_balloonBottomLocation + screenHeight * 0.2,
        ).animate(
          CurvedAnimation(
            parent: _controllerFloatUp,
            curve: Curves.easeOut,
            reverseCurve: Curves.bounceIn,
          ),
        );

    _animationGrowSize =
        Tween(begin: 50.0 * widget.balloonSize, end: _balloonWidth).animate(
          CurvedAnimation(
            parent: _controllerGrowSize,
            curve: Curves.elasticOut,
            reverseCurve: Curves.easeInExpo,
          ),
        );

    _animationPulse = Tween(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controllerPulse, curve: Curves.bounceInOut),
    );

    _animationFlyAway =
        Tween(
          begin: 0.0,
          end: -screenHeight * 5, 
        ).animate(
          CurvedAnimation(
            parent: _controllerFlyAway,
            curve: Curves.easeIn, 
          ),
        );

    return AnimatedBuilder(
      animation: Listenable.merge([
        _animationFloatUp,
        _animationRotateDegrees,
        _animationGrowSize,
        _animationFlyAway,
      ]),
      builder: (context, child) {
        double top =
            _balloonY + _animationFloatUp.value + _animationFlyAway.value;
        return Positioned(
          left: _balloonX,
          top: top,
          child: Transform.rotate(
            alignment: Alignment.center,
            angle:
                _animationRotateDegrees.value * 0.0174533, // Convert to radians
            child: Container(
              width: _animationGrowSize.value * _animationPulse.value,
              child: child,
            ),
          ),
        );
      },
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _balloonX += details.delta.dx;
            _balloonY += details.delta.dy;
          });
        },
        onTap: () {
          if (widget.onTap != null) {
            widget.onTap!();
          }
          if (!_controllerFlyAway.isAnimating) {
            if (_controllerFloatUp.isCompleted) {
              _controllerFloatUp.reverse();
              _controllerGrowSize.reverse();
            } else if (!_controllerFloatUp.isAnimating) {
              _controllerFloatUp.forward();
              _controllerGrowSize.forward();
            }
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
              widget.imagePath,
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
