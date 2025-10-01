class BorrowSalaryFormModel {
  final String reason;
  final num amount;

  BorrowSalaryFormModel({
    required this.reason,
    required this.amount,
  });

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['reason'] = reason;
    data['amount'] = amount;
    return data;
  }
}
