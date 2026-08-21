class Urls {
  static const String baseUrl = 'https://task.teamrabbil.com/api/v1';

  static String registration = '$baseUrl/registration';
  static String login = '$baseUrl/login';
  static String profileUpdate = '$baseUrl/profileUpdate';
  static String createTask = '$baseUrl/createTask';
  static String updateTaskStatus(String id, String status) => '$baseUrl/updateTaskStatus/$id/$status';
  static String listTaskByStatus(String status) => '$baseUrl/listTaskByStatus/$status';
  static String deleteTask(String id) => '$baseUrl/deleteTask/$id';
  static String taskStatusCount = '$baseUrl/taskStatusCount';
  static String recoverVerifyEmail(String email) => '$baseUrl/RecoverVerifyEmail/$email';
  static String recoverVerifyOTP(String email, String otp) => '$baseUrl/RecoverVerifyOTP/$email/$otp';
  static String recoverResetPass = '$baseUrl/RecoverResetPass';
}
