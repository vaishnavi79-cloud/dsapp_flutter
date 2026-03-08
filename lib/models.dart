class FoodEntryCreate {
  final String date; // "YYYY-MM-DD"
  final String itemName;
  final num preparedQty;
  final num consumedQty;

  FoodEntryCreate({
    required this.date,
    required this.itemName,
    required this.preparedQty,
    required this.consumedQty,
  });

  Map<String, dynamic> toJson() => {
    'date': date,
    'item_name': itemName,
    'prepared_qty': preparedQty,
    'consumed_qty': consumedQty,
  };
}

class FoodEntryOut {
  final int id;
  final String date;
  final String itemName;
  final num preparedQty;
  final num consumedQty;
  final num wastage;

  FoodEntryOut({
    required this.id,
    required this.date,
    required this.itemName,
    required this.preparedQty,
    required this.consumedQty,
    required this.wastage,
  });

  factory FoodEntryOut.fromJson(Map<String, dynamic> j) {
    return FoodEntryOut(
      id: j['id'] as int,
      date: j['date'] as String,
      itemName: j['item_name'] as String,
      preparedQty: (j['prepared_qty'] as num),
      consumedQty: (j['consumed_qty'] as num),
      wastage: (j['wastage'] as num),
    );
  }
}

class PredictionPoint {
  final String ds;
  final num yhat;
  PredictionPoint({required this.ds, required this.yhat});
  factory PredictionPoint.fromJson(Map<String, dynamic> j) {
    return PredictionPoint(ds: j['ds'] as String, yhat: (j['yhat'] as num));
  }
}
