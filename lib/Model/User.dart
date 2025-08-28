class User {
  static const nameTable = 'user_table';
  int id;
  String nUser;
  int pvMeter;
  double priceClock;

  User({
    required this.id,
    required this.nUser,
    required this.pvMeter,
    required this.priceClock,
  });



  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'Name User': nUser,
      'PVMeter': pvMeter,

      'PriceClock': priceClock
    };
  }

  @override
  String toString() {
    return 'User(id:$id,Name User:$nUser ,Primary Value of Meter:$pvMeter,Price of Clock: $priceClock)';
  }
}
