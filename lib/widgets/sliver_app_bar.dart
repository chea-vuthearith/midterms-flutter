import 'package:flutter/material.dart';

class SliverAppBarWidget extends StatelessWidget {
  const SliverAppBarWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.brown,
      expandedHeight: 250.0,
      floating: false,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: const Text('Parallax Effect'),
        background: Image.asset(
          'assets/images/BeginningGoogleFlutter-Balloon.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}