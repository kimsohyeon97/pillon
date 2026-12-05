// 앱 전체에서 같이 쓰는 색과 크기 모음

import 'package:flutter/material.dart';

class AppColors {
  // 바탕
  static const background = Color.fromARGB(255, 239, 240, 242); // 화면 바탕
  static const surface = Color(0xFFFCFCFD); // 카드
  static const tabBar = Color(0xFFFFFFFF); // 하단 탭 배경

  // 버튼 / 칩
  static const primary = Color(0xFF4E5056); // 버튼 글자, 선택 테두리
  static const fill = Color(0xFFF1F2F3); // 작은 버튼 배경
  static const fillPressed = Color(0xFFE5E8EB); // 눌렀을 때

  // 글자
  static const textMain = Color(0xFF191E27); // 기본 글자
  static const textBody = Color(0xFF4E5056); // 버튼 글자
  static const textSub = Color(0xFF6B7481); // 흐린 글자
  static const tabItem = Color(0xFF34373D); // 하단 탭 아이콘/글자

  // 선
  static const line = Color(0xFFF1F1F3);

  // 크기
  static const double screenMargin = 12; // 카드 좌우 여백
  static const double cardGap = 10; // 카드 사이 간격
  static const double cardRadius = 20; // 카드 모서리
}
