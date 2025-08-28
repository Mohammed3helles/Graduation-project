class Record {
  static const nameTable = 'record_table';
  int id;
  int noMonth;
  int consumption;
  String dataAdded;
  double fPrice;
  int oldReading;
  int newReading;
  String? imageCropper;
  String? image;
  int userId;

  Record({
    required this.id,
    required this.noMonth,
    required this.consumption,
    required this.dataAdded,
    required this.fPrice,
    required this.oldReading,
    required this.newReading,
    required this.imageCropper,
    required this.image,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'noMonth': noMonth,
      'consumption': consumption,
      'dataAdded': dataAdded,
      'fPrice': fPrice,
      'oldReading': oldReading,
      'newReading': newReading,
      'imageCropper': imageCropper,
      'image': image,
      'userId': userId
    };
  }

  @override
  String toString() {
    return 'Record(id:$id,Number Month:$noMonth,final Consumption:$consumption,Data Added:$dataAdded,final Price:$fPrice,Old Reading:$oldReading,New Reading:$newReading,Image :${image!.length},ImageCropper :${imageCropper!.length},userId:$userId)==============';
  }
}
