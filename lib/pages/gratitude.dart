import 'package:flutter/material.dart';

class Gratitude extends StatefulWidget {
  final int radioGroupValue;

  Gratitude({Key? key, required this.radioGroupValue}) : super(key: key);

  @override
  _GratitudeState createState() => _GratitudeState();
}

class _GratitudeState extends State<Gratitude> {
  late int _radioGroupValue;
  late String _selectedGratitude;
  final List<String> _gratitudeList = ['Reading', 'Exercise', 'Cooking']; // Changed to activities

  @override
  void initState() {
    super.initState();
    _radioGroupValue = widget.radioGroupValue;
    _selectedGratitude = ""; // Initialize with an empty string
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Container(
            color: Colors.purple, // Changed from Colors.blueAccent
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              'Activity Selector', // Changed from 'About'
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.pop(context, _selectedGratitude),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: <Widget>[
              Text(
                'Select your recent activity:', // Changed instruction text
                style: TextStyle(fontSize: 24),
              ),
              SizedBox(height: 20),
              for (int index = 0; index < _gratitudeList.length; index++)
                Row(
                  children: [
                    Radio(
                      value: index,
                      groupValue: _radioGroupValue,
                      onChanged: (int? value) {
                        _radioOnChanged(value!);
                      },
                    ),
                    Text(
                      _gratitudeList[index],
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _radioOnChanged(int index) {
    setState(() {
      _radioGroupValue = index;
      _selectedGratitude = _gratitudeList[index];
    });
    Navigator.pop(context, _selectedGratitude); // Automatically navigate back with the selected value
  }
}