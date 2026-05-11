// 1. 창고데이터
import 'package:flutter/material.dart';
import 'package:flutter_blog/_core/constants/move.dart';
import 'package:flutter_blog/_core/utils/my_device.dart';
import 'package:flutter_blog/_core/utils/my_http.dart';
import 'package:flutter_blog/data/repository/user_repository.dart';
import 'package:flutter_blog/main.dart';
import 'package:flutter_blog/ui/pages/post/list_page/post_list_vm.dart';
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
  final mContext = navigatorKey.currentContext!;
  UserRepository userRepository = UserRepository.instance;

  // 초기값
  @override
  SessionUser build() {
    return SessionUser();
  }

  // 자동 로그인
  Future<void> autoLogin() async {
    // 1. 디바이스에 토큰이 있는지 검증하고 가져오기
    String? accessToken = await secureStorage.read(key: "accessToken");
    print("========== autoLogin : ${accessToken} ==========");

    // 2. 존재하면, 존재하지 않으면
    if (accessToken != null) {
      final response = await userRepository.autoLogin(accessToken);
      print("========== response : ${response} ==========");

      if (response["success"]) {
        print("==================== 자동 로그인 성공 ====================");
        // 상태 갱신
        state = SessionUser.fromMap(response["response"]);
        state.accessToken = accessToken;

        // dio 세팅
        dio.options.headers["Authorization"] = state.accessToken;

        // 화면 이동 (로그인 화면의 context가 필요함)
        // 방법 1. 로그인 화면에서 자동로그인 호출할 때 매개변수로 context 전달 (비추!)
        // 방법 2. then 방식 사용
        // 방법 3. GlobalKey(제일 위에 있는 화면의 context를 글로벌하게 관리) (추천!)
        // 비즈니스 책임 위배한 코드!
        Navigator.popAndPushNamed(mContext, Move.postListPage);
      }
    }
  }

  // 상태 갱신 (로그인)
  Future<void> login(String username, String password) async {
    final response = await userRepository.login(username, password);
    print(response["response"]);
    state = SessionUser.fromMap(response["response"]);

    // 1. 디바이스 저장
    secureStorage.write(key: "accessToken", value: state.accessToken);

    // 2. DIO 세팅
    dio.options.headers["Authorization"] = state.accessToken;

    Navigator.popAndPushNamed(mContext, Move.postListPage);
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
