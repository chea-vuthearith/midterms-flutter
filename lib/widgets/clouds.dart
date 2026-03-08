import 'package:flutter/material.dart';

class AnimatedCloudsWidget extends StatefulWidget {
  const AnimatedCloudsWidget({super.key});

  @override
  AnimatedCloudsWidgetState createState() => AnimatedCloudsWidgetState();
}

class AnimatedCloudsWidgetState extends State<AnimatedCloudsWidget>
    with TickerProviderStateMixin {
  late AnimationController _controllerMove;
  late Animation<double> _animationMove;

  @override
  void initState() {
    super.initState();
    _controllerMove = AnimationController(
      duration: Duration(seconds: 20),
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
    double screenWidth = MediaQuery.of(context).size.width;
    double cloudsWidth = screenWidth;

    _animationMove = Tween(
      begin: 0.0,
      end: cloudsWidth,
    ).animate(CurvedAnimation(parent: _controllerMove, curve: Curves.linear));

    return Opacity(
      opacity: 0.5,
      child: AnimatedBuilder(
        animation: _animationMove,
        builder: (context, child) {
          return Stack(
            children: [
              Transform.translate(
                offset: Offset(_animationMove.value, 0),
                child: Image.asset(
                  'assets/images/Cartoon_Clouds_Set_Transparent_PNG_Clip_Art_Image.png',
                  width: cloudsWidth,
                  fit: BoxFit.contain,
                ),
              ),
              Transform.translate(
                offset: Offset(_animationMove.value - cloudsWidth, 0),
                child: Image.asset(
                  'assets/images/Cartoon_Clouds_Set_Transparent_PNG_Clip_Art_Image.png',
                  width: cloudsWidth,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
