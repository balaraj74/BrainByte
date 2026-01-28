/// BrainByte App Configuration
class AppConfig {
  AppConfig._();
  
  // App Info
  static const String appName = 'BrainByte';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Your Mental Health Companion';
  
  // API Configuration
  static const String baseUrl = 'https://api.brainbyte.ai/v1';
  static const String stagingUrl = 'https://staging-api.brainbyte.ai/v1';
  
  // Timeouts
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000;
  
  // Session Configuration
  static const int accessTokenExpiry = 3600; // 1 hour
  static const int refreshTokenExpiry = 2592000; // 30 days
  
  // Check-in Configuration
  static const int maxCheckInDuration = 1800; // 30 minutes
  static const int minMessageInterval = 500; // 0.5 seconds
  
  // Mood Tracking
  static const int maxMoodEntriesPerDay = 5;
  static const int moodHistoryDays = 30;
  
  // Crisis Detection
  static const int crisisResponseTimeout = 5000; // 5 seconds
  static const bool crisisAutoEscalate = true;
  
  // Data Retention (in days)
  static const int chatRetentionDays = 30;
  static const int moodRetentionDays = 365;
  
  // Privacy Settings
  static const bool defaultAnalyticsEnabled = false;
  static const bool defaultNotificationsEnabled = true;
  
  // Helplines (India)
  static const List<Map<String, String>> helplines = [
    {
      'name': 'iCall',
      'phone': '9152987821',
      'hours': 'Mon-Sat, 8am-10pm',
      'description': 'Psychosocial helpline',
    },
    {
      'name': 'Vandrevala Foundation',
      'phone': '1860-2662-345',
      'hours': '24/7',
      'description': 'Mental health support',
    },
    {
      'name': 'NIMHANS',
      'phone': '080-46110007',
      'hours': '24/7',
      'description': 'Crisis intervention',
    },
    {
      'name': 'Emergency',
      'phone': '112',
      'hours': '24/7',
      'description': 'Emergency services',
    },
  ];
  
  // Supported Languages
  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'hi', 'name': 'हिंदी'},
    {'code': 'ta', 'name': 'தமிழ்'},
    {'code': 'te', 'name': 'తెలుగు'},
    {'code': 'bn', 'name': 'বাংলা'},
    {'code': 'mr', 'name': 'मराठी'},
  ];
  
  // Age Groups
  static const List<Map<String, dynamic>> ageGroups = [
    {'id': '13-17', 'label': '13-17 years', 'isMinor': true},
    {'id': '18-21', 'label': '18-21 years', 'isMinor': false},
    {'id': '22-25', 'label': '22-25 years', 'isMinor': false},
  ];
}
