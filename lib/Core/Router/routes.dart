class AppRoutes {
  // === RUTAS DE AUTENTICACIÓN ===
  static const String splash = 'splash';
  static const String login = 'login';
  static const String register = 'register';
  static const String registerStep2 = 'register-step2';
  static const String forgotPassword = 'forgot-password';

  // === RUTAS PRINCIPALES ===
  static const String home = 'home';
  static const String feed = 'feed';
  static const String activities = 'activities';
  static const String community = 'community';
  static const String profile = 'profile';

  // === RUTAS SECUNDARIAS ===
  static const String activityDetail = 'activity-detail';
  static const String createPost = 'create-post';
  static const String createCommunity = 'create-community';
  static const String chat = 'chat';
  static const String conversations = 'conversations';
  static const String diary = 'diary';
  static const String settings = 'settings';
  static const String encryptionStats = 'encryption-stats';

  // === PATHS DE AUTENTICACIÓN ===
  static const String splashPath = '/';
  static const String loginPath = '/login';
  static const String registerPath = '/register';
  static const String registerStep2Path = '/register/step2';
  static const String forgotPasswordPath = '/forgot-password';

  // === PATHS PRINCIPALES CON NAVEGACIÓN ANIDADA ===
  static const String homePath = '/home';
  static const String feedPath = '/home/feed';
  static const String activitiesPath = '/home/activities';
  static const String communityPath = '/home/community';
  static const String profilePath = '/home/profile';

  // === PATHS SECUNDARIOS CON PARÁMETROS ===
  static const String activityDetailPath = '/activity/:activityId';
  static const String createPostPath = '/create-post';
  static const String createCommunityPath = '/create-community';
  static const String chatPath = '/chat';
  static const String conversationsPath = '/conversations';
  static const String diaryPath = '/diary';
  static const String settingsPath = '/settings';
  static const String encryptionStatsPath = '/encryption-stats';

  // === DEEP LINKS HELPERS ===
  static String getActivityDetailPath(String activityId) =>
      '/activity/$activityId';
  
  static String getProfilePath({String? userId}) =>
      userId != null ? '/home/profile/$userId' : '/home/profile';
  
  static String getChatPath({String? conversationId}) =>
      conversationId != null ? '/chat/$conversationId' : '/chat';
}
