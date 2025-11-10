class ApiConstants {
  // Base URLs para diferentes entornos
  static const String prodBaseUrl = 'https://api.aura-app.com/api/v1';
  static const String stagingBaseUrl = 'https://staging-api.aura-app.com/api/v1';
  static const String devBaseUrl = 'http://localhost:3001/api/v1';
  
  // URL base actual (cambiar según el entorno)
  static const String baseUrl = devBaseUrl; // Cambiar a prodBaseUrl en producción
  
  // Auth endpoints
  static const String auth = '/auth';
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refresh = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String recoverPassword = '/auth/recover-password';
  static const String resetPassword = '/auth/reset-password';
  
  // Social endpoints
  static const String publications = '/publications';
  static const String profiles = '/profiles';
  static const String feed = '/feed';
  static const String posts = '/posts';
  
  // Users endpoints
  static const String users = '/users';
  static const String me = '/users/me';
  
  // Actividades endpoints
  static const String activities = '/activities';
  static const String categories = '/categories';
  
  // Comunidad endpoints
  static const String community = '/community';
  static const String groups = '/groups';
  
  // Diario endpoints
  static const String diary = '/diary';
  static const String entries = '/entries';
  
  // Profile endpoints
  static const String profile = '/profile';
  static const String avatar = '/profile/avatar';
  
  // Timeout constants
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
  
  // Retry constants
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 1);
}

class ApiEndpoints {
  // Publications
  static String getPublications() => ApiConstants.publications;
  static String getPublicationById(String id) => '${ApiConstants.publications}/$id';
  static String createPublication() => ApiConstants.publications;
  static String likePublication(String id) => '${ApiConstants.publications}/$id/like';
  static String unlikePublication(String id) => '${ApiConstants.publications}/$id/like';
  
  // Comments
  static String getComments(String publicationId) => 
      '${ApiConstants.publications}/$publicationId/comments';
  static String createComment(String publicationId) => 
      '${ApiConstants.publications}/$publicationId/comments';
  static String deleteComment(String publicationId, String commentId) => 
      '${ApiConstants.publications}/$publicationId/comments/$commentId';
      
  // Profiles
  static String createProfile() => ApiConstants.profiles;
  static String updateProfile(String userId) => '${ApiConstants.profiles}/$userId';
  static String addFriend(String userId) => '${ApiConstants.profiles}/$userId/friends';
  static String blockUser(String userId) => '${ApiConstants.profiles}/$userId/blocked-users';
}
