// 화면에 보여 줄 때 약 이름의 괄호와 괄호 안 글자를 지움
// 예) 이소티논연질캡슐10밀리그램(이소트레티노인) -> 이소티논연질캡슐10밀리그램
// 괄호를 지우면 아무 글자도 안 남는 이름은 원래 이름을 그대로 돌려줌
String shortDrugName(String name) {
  final shortened = name
      .replaceAll(RegExp(r'\([^()]*\)'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  return shortened.isEmpty ? name : shortened;
}
