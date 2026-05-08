import 'package:flutter_blog/data/repository/user_repository.dart';

void main() async {
  final userRepository = UserRepository.instance;

  await userRepository.autoLogin(
      "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzUxMiJ9.eyJpbWdVcmwiOiIvaW1hZ2VzLzEucG5nIiwic3ViIjoibWV0YWNvZGluZyIsImlkIjoxLCJleHAiOjE3NzgzNzYyMzksInVzZXJuYW1lIjoic3NhciJ9.PPBlJicFLL03YhSpE87U-u_AIuFkPmRra122pgav70dXbbNYyjr4e5TZYaHHJNOPTJ-qk45BxSooBk3PY8RzTQ");
}
