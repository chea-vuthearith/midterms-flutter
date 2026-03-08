import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../widgets/balloon.dart';
import '../widgets/clouds.dart';

class HomeScreen extends StatefulWidget {
  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final AudioPlayer player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _playBackgroundSound();
  }

  void _playBackgroundSound() async {
    await player.setReleaseMode(ReleaseMode.loop);
    await player.setVolume(1.0);
    await player.play(
      UrlSource(
        "https://cdn.pixabay.com/audio/2026/01/16/audio_02fd89def8.mp3",
      ),
    );
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Balloon Animation')),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              AnimatedCloudsWidget(),
              AnimatedBalloonWidget(
                floatDuration: Duration(seconds: 5),
                growDuration: Duration(seconds: 2),
                rotateDuration: Duration(seconds: 1),
                pulseDuration: Duration(milliseconds: 300),
                flyAwayDuration: Duration(milliseconds: 200),
                startingX: 0,
                balloonSize: 0.6,
              ),
              AnimatedBalloonWidget(
                floatDuration: Duration(seconds: 12),
                growDuration: Duration(seconds: 6),
                rotateDuration: Duration(seconds: 3),
                pulseDuration: Duration(milliseconds: 800),
                flyAwayDuration: Duration(milliseconds: 200),
                startingX: 50,
                balloonSize: 1.3,
              ),

              AnimatedBalloonWidget(
                floatDuration: Duration(seconds: 7),
                growDuration: Duration(seconds: 3),
                rotateDuration: Duration(milliseconds: 1500),
                pulseDuration: Duration(milliseconds: 400),
                flyAwayDuration: Duration(milliseconds: 500),
                startingX: 100,
                balloonSize: 0.8,
              ),
              AnimatedBalloonWidget(
                floatDuration: Duration(seconds: 4),
                growDuration: Duration(seconds: 2),
                rotateDuration: Duration(milliseconds: 800),
                pulseDuration: Duration(milliseconds: 200),
                flyAwayDuration: Duration(milliseconds: 500),
                startingX: 150,
                balloonSize: 1.5,
              ),
              AnimatedBalloonWidget(
                floatDuration: Duration(seconds: 8),
                growDuration: Duration(seconds: 4),
                rotateDuration: Duration(seconds: 2),
                pulseDuration: Duration(milliseconds: 500),
                flyAwayDuration: Duration(milliseconds: 200),
                startingX: 200,
                balloonSize: 1.0,
              ),
              AnimatedBalloonWidget(
                floatDuration: Duration(seconds: 15),
                growDuration: Duration(seconds: 8),
                rotateDuration: Duration(seconds: 4),
                pulseDuration: Duration(milliseconds: 1000),
                flyAwayDuration: Duration(milliseconds: 200),
                startingX: 250,
                balloonSize: 0.5,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
