//class for fetching

class TapData {
  final int id;
  final String cardNumber;
  final DateTime dateTime;

  TapData({required this.id, required this.cardNumber, required this.dateTime});
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'cardNumber': cardNumber,
      'dateTime': dateTime.toString(),
      // 'dateTime': dateTime.toIso8601String(),
    };
  }

  factory TapData.fromMap(Map<String, dynamic> map) {
    return TapData(
      id: map['id'],
      cardNumber: map['cardNumber'],
      dateTime: DateTime.parse(map['dateTime']),
    );
  }
}
