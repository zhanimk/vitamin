
class Vitamin {
  final String id;
  String name;
  String dosage;
  String time; // 'Morning', 'Afternoon', 'Evening'
  String icon;
  bool isTaken;

  Vitamin({
    required this.id,
    required this.name,
    required this.dosage,
    required this.time,
    required this.icon,
    this.isTaken = false,
  });
}
