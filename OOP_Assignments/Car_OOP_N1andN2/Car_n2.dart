class Car_n2 {
  int _carID;
  String _carName;
  String _carType;
  double _carPrice;

  double _discount = 0.15;
  double? _totalPrice;

  Car_n2(this._carID, this._carName, this._carType, this._carPrice) {
    _totalPrice = _carPrice - (_carPrice * _discount);
  }

  void setId(int id) {
    _carID = id;
  }

  int getId() => _carID;

  void setName(String name) {
    _carName = name;
  }

  String getName() => _carName;

  void setType(String type) {
    _carType = type;
  }

  String getType() => _carType;

  void setPrice(double price) {
    _carPrice = price;
    _totalPrice = _carPrice - (_carPrice * _discount);
  }

  double getPrice() => _carPrice;

  double getDiscount() => _discount;
  double? getTotalPrice() => _totalPrice;

  void getCarInfo() {
    print("Car ID: $_carID");
    print("Car Name: $_carName");
    print("Car Type: $_carType");
    print("Car Price: $_carPrice");
    print("Discount: $_discount");
    print("Total Price: $_totalPrice\n");
  }
}
