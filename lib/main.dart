// IP DIALER version COPY from AOL-DIALER
// - Full updated Dart code with:
// - Follow up Yes/No radio buttons
// - Follow up DatePicker (only future dates)
// - Posting follow-up data on submit
// - Display logic improvements for mobile usability


// NOTE: SMSCountry login-based OTP verification
import 'dart:async';
import 'package:provider/provider.dart';
import 'dart:math';
import 'package:flutter/services.dart';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';

  
  String icallerName = '';
  String icallerState = '';
  String icallerPhone = '';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => IdleTimerProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lead Caller App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginScreen(), // ✅ your login screen as the start
    );
  }
}

class LeadCallerScreen extends StatefulWidget {

 final String callerName;
 final String callerPhone;
 final String callerState;
 final VoidCallback onLogout; // ✅ THIS MUST EXIST

LeadCallerScreen({
  required this.callerName,
  required this.callerPhone,
  required this.callerState,
  required this.onLogout,
});

  @override
  _LeadCallerScreenState createState() => _LeadCallerScreenState();
}

// Other class definitions follow here...
