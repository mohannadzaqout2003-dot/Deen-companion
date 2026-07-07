import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';

class LiveClockText extends StatefulWidget {
  final String locale;

  const LiveClockText({super.key, this.locale = 'en'});

  @override
  _LiveClockTextState createState() => _LiveClockTextState();
}

class _LiveClockTextState extends State<LiveClockText> {
  late Timer _timer;
  late String _currentTime;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateTime();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _updateTime() {
    final now = DateTime.now();
    final formatter = DateFormat('hh:mm:ss a', widget.locale);
    setState(() {
      _currentTime = formatter.format(now);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _currentTime,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 24,
      ),
    );
  }
}