class ConstantUri {
  static const baseUri = "https://dummyjson.com";
  static const postPath = "$baseUri/posts";

  // Backend API: http://localhost:30034/swagger-ui/index.html
  // Use 10.0.2.2 for Android Emulator to access localhost
  static const baseLocalUri = "http://10.0.2.2:30034";
  static const loginUri = "$baseLocalUri/api/oauth/token";
  static const registerUri = "$baseLocalUri/api/oauth/register";
}