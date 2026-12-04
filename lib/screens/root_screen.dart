// 하단 탭 3개(통계, 홈, 보관함)로 화면을 오가는 앱 기본 틀

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

import 'adherence/adherence_screen.dart';
import 'home/home_screen.dart';
import 'storage/storage_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _index = 1; // 앱을 켜면 가운데 홈 탭부터 보임 (0=통계, 1=홈, 2=보관함)

  final _controller = PageController(initialPage: 1); // 시작 페이지도 홈

  // 화면이 사라질 때 PageController 정리
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // 좌우로 밀어서 탭 이동 (양 끝에서는 더 밀리지 않음)
      body: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
        child: PageView(
          controller: _controller,
          physics: const ClampingScrollPhysics(),
          onPageChanged: (i) => setState(() => _index = i),
          children: const [AdherenceScreen(), HomeScreen(), StorageScreen()],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.tabItem,
        unselectedItemColor: AppColors.textSub,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.tabBar,
        elevation: 0,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: _index,
        // 탭을 누르면 움직임 없이 바로 그 화면으로
        onTap: (i) {
          setState(() => _index = i);
          _controller.jumpToPage(i);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_rounded),
            label: '통계',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: '홈'),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_rounded),
            label: '보관함',
          ),
        ],
      ),
    );
  }
}
