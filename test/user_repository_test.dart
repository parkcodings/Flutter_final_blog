import 'package:flutter_blog/data/repository/user_repository.dart';

void main() async {
  final userRepository = UserRepository.instance;

  await userRepository.login("ssar", "1234");
}
