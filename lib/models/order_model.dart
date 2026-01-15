class OrderModel {
  int? id;
  String foodName;
  int quantity;
  String note;

  OrderModel({this.id, required this.foodName, required this.quantity, required this.note});

  Map<String, dynamic> toMap() {
    return {'id': id, 'foodName': foodName, 'quantity': quantity, 'note': note};
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'],
      foodName: map['foodName'],
      quantity: map['quantity'],
      note: map['note'],
    );
  }
}