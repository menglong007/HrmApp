
class PayrollItemModel {
  final String name;
  final num amount;
  final String? unit;

  PayrollItemModel({
    required this.name,
    required this.amount,
    this.unit,
  });

  factory PayrollItemModel.toJson(Map<String, dynamic> json) {
    return PayrollItemModel(
      name: json['name'],
      amount: json['amount'],
      unit: json['unit'],
    );
  }
}

class PayrollDetailModel {
  final String fullname;
  final String date;
  final String position;
  final num salary;
  final num total;
  final List<PayrollItemModel> items;
  final List<PayrollItemModel> totalItems;

  PayrollDetailModel({
    required this.fullname,
    required this.date,
    required this.position,
    required this.salary,
    required this.total,
    required this.items,
    required this.totalItems
  });

  factory PayrollDetailModel.fromJson(Map<String, dynamic> json) {
    return PayrollDetailModel(
      fullname: json['fullname'],
      date: json['date'],
      position: json['position'],
      salary: json['salary'],
      total: json['total'],
      items: List<PayrollItemModel>.from(json['items'].map<PayrollItemModel>((x) => PayrollItemModel.toJson(x))),
      totalItems: List<PayrollItemModel>.from(json['totalItems'].map<PayrollItemModel>((x) => PayrollItemModel.toJson(x))),
    );
  }

}