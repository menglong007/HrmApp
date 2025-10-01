
class PayrollModel {
  final String id;
  final String date;
  final num amount;

  PayrollModel({
    required this.id,
    required this.date,
    required this.amount,
  });

  factory PayrollModel.fromJson(Map<String, dynamic> json) {
    return PayrollModel(
      id: json['id'],
      date: json['date'],
      amount: json['amount'],
    );
  }
}