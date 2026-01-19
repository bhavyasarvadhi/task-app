List<DateTime> getWeekDays(int wekoffset) {
  final today=DateTime.now();
  DateTime startOfWeek=today.subtract(Duration(days: today.weekday - 1));
  startOfWeek=startOfWeek.add(Duration(days: wekoffset * 7));
  
  return List.generate(7, (index) => startOfWeek.add(Duration(days: index)));
  
}