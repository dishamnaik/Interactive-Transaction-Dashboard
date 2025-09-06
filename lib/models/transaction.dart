class Transaction {
  final String id;
  final String name;
  final double amount;
  final DateTime date;
  String status;

  Transaction({
    required this.id,
    required this.name,
    required this.amount,
    required this.date,
    required this.status,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      name: json['name'],
      amount: json['amount'].toDouble(),
      date: DateTime.parse(json['date']),
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'date': date.toIso8601String(),
      'status': status,
    };
  }

  Transaction copyWith({String? status}) {
    return Transaction(
      id: id,
      name: name,
      amount: amount,
      date: date,
      status: status ?? this.status,
    );
  }
}
