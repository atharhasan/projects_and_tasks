import 'package:flutter/material.dart';

import 'core/app/app.dart';
import 'core/di/app_injection.dart';

void main() {
  setupDependencies();
  runApp(const App());
}
