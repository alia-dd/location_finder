import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class CommonMethods {
  checkConnectivity(BuildContext context) async {
    var connectionResult = await Connectivity().checkConnectivity();

    if (connectionResult == ConnectivityResult.none) {
      if (!context.mounted) return;
      displaySnackBar("Connect to the internet to continue, and Try Again", context);
      return;
    }

    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isEmpty || result[0].rawAddress.isEmpty) {
        if (!context.mounted) return;
        displaySnackBar("Connect to the internet to continue, and Try Again", context);
      }
    } on SocketException catch (_) {
      if (!context.mounted) return;
      displaySnackBar("Connect to the internet to continue, and Try Again", context);
    }
  }

  void displaySnackBar(String messageText, BuildContext context) {
    var snackBar = SnackBar(content: Text(messageText));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
