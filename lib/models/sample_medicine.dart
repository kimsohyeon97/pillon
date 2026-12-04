// 보관함 화면에 보여 줄 예시 약 (마일스톤 9에서 DB로 바꾸면 지움)
class SampleMedicine {
  const SampleMedicine({
    required this.name,
    required this.weekdays,
    required this.slots,
  });
  final String name; // 약 이름
  final int
  weekdays; // 복용 요일 (월=1, 화=2, 수=4, 목=8, 금=16, 토=32, 일=64를 더한 값. 매일=127)
  final List<int> slots; // 복용 시간대 번호 (0=아침, 1=점심, 2=저녁, 3=취침 전)
}
