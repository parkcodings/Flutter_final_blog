// 1. 창고데이터
import 'package:flutter_blog/_core/utils/my_device.dart';
import 'package:flutter_blog/_core/utils/my_http.dart';
import 'package:flutter_blog/data/repository/user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SessionUser {
  int? id;
  String? username;
  String? imgUrl;
  String? accessToken;
  bool isLogin;

  SessionUser({
    this.id,
    this.username,
    this.imgUrl,
    this.accessToken,
    this.isLogin = false,
  });

  SessionUser.fromMap(Map<String, dynamic> m)
      : id = m["id"],
        username = m["username"],
        imgUrl = m["imgUrl"],
        accessToken = m["accessToken"],
        isLogin = true;
}

// 2. 창고
class SessionGVM extends Notifier<SessionUser> {
  UserRepository userRepository = UserRepository.instance;

  // 초기값
  @override
  SessionUser build() {
    return SessionUser();
  }

  // 상태 갱신 (로그인)
  Future<void> login(String username, String password) async {
    final map = await userRepository.login(username, password);
    state = SessionUser.fromMap(map["response"]);

    // 1. 디바이스 저장
    secureStorage.write(key: "accessToken", value: state.accessToken);

    // 2. DIO 세팅
    dio.options.headers["Authorization"] = state.accessToken;
  }

  // 로그아웃
  Future<void> logout() async {
    state = SessionUser();

    // 1. 디바이스 저장
    await secureStorage.delete(key: "accessToken");

    // 2. DIO 세팅
    dio.options.headers["Authorization"] = "";
  }
}

// 3. 창고관리자
final sessionProvider =
    NotifierProvider<SessionGVM, SessionUser>(() => SessionGVM());
