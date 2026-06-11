import 'dart:io';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> ensureTrackingPermissions(BuildContext context) async {
  if (!Platform.isAndroid) {
    return true;
  }

  final notificationStatus = await Permission.notification.request();

  final locationStatus = await Permission.location.request();

  if (!locationStatus.isGranted) {
    if (context.mounted) {
      await showDialog<void>(
        context: context,
        builder:
            (context) => AlertDialog(
              title: const Text('Location permission required'),
              content: const Text(
                'CloudLink needs location permission before continuous tracking can start.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('OK'),
                ),
                TextButton(
                  onPressed: () {
                    openAppSettings();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Open Settings'),
                ),
              ],
            ),
      );
    }

    return false;
  }

  if (!notificationStatus.isGranted) {
    if (context.mounted) {
      await showDialog<void>(
        context: context,
        builder:
            (context) => AlertDialog(
              title: const Text('Notification permission required'),
              content: const Text(
                'CloudLink needs notification permission so Android can show the required tracking notification while continuous tracking is active.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('OK'),
                ),
                TextButton(
                  onPressed: () {
                    openAppSettings();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Open Settings'),
                ),
              ],
            ),
      );
    }

    return false;
  }

  return true;
}
