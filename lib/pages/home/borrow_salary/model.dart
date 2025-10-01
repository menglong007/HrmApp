class BorrowSalaryModel {
  final String id;
  final String date;
  final num amount;
  final String reason;
  final num status;

  BorrowSalaryModel({
    required this.id,
    required this.date,
    required this.amount,
    required this.reason,
    this.status = 0,
  });

  factory BorrowSalaryModel.fromJson(Map<String, dynamic> json) {
    var dates = json['date'].split('-');
    return BorrowSalaryModel(
      id: json['id'],
      date: "${dates[2]}/${dates[1]}/${dates[0]}",
      amount: json['amount'],
      reason: json['reason'],
      status: json['status'],
    );
  }
}
