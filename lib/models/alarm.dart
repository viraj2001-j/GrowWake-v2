class Alarm {
  String id;
  String name;
  int hour;
  int minute;
  bool isEnabled;
  List<int> repeatDays;
  String challenge;

  // Constructor
  Alarm({
    required this.id,
    required this.name,
    required this.hour,
    required this.minute,
    required this.isEnabled,
    required this.repeatDays,
    required this.challenge,
  });

  Alarm morningAlarm = Alarm(
  id: 'alarm_1',
  name: 'Morning Growth',
  hour: 7,
  minute: 0,
  isEnabled: true,
  repeatDays: [1, 2, 3, 4, 5],
  challenge: 'Water Your Plant',
  );

  
}
