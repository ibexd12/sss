import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class EnvConfig {
  static EnvConfig? _instance;
  static EnvConfig get instance => _instance!;
  
  final String baseUrlEmulator;
  final String baseUrlDesktop;
  final bool useEmulator;
  
  const EnvConfig({
    required this.baseUrlEmulator,
    required this.baseUrlDesktop,
    required this.useEmulator,
  });
  
  static Future<void> initialize() async {
    if (_instance != null) return;
    
    try {
      final configString = await rootBundle.loadString('assets/env/dev.json');
      final config = jsonDecode(configString) as Map<String, dynamic>;
      
      _instance = EnvConfig(
        baseUrlEmulator: config['baseUrlEmulator'] as String,
        baseUrlDesktop: config['baseUrlDesktop'] as String,
        useEmulator: config['useEmulator'] as bool? ?? true,
      );
    } catch (e) {
      // Fallback configuration
      _instance = const EnvConfig(
        baseUrlEmulator: 'http://10.0.2.2:5230',
        baseUrlDesktop: 'http://localhost:5230',
        useEmulator: true,
      );
    }
  }
  
  String get baseUrl {
    if (kIsWeb || Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      return baseUrlDesktop;
    }
    return useEmulator ? baseUrlEmulator : baseUrlDesktop;
  }
}