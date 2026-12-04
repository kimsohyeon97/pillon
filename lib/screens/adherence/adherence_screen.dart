// 통계 탭 화면 (마일스톤 8에서 만듦)

import 'package:flutter/material.dart';

class AdherenceScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AdherenceScreen> createState() => _AdherenceScreenState();
}

class _AdherenceScreenState extends State<AdherenceScreen> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('통계'));
  }
}
