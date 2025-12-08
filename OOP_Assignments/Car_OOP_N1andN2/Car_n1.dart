class Car_n1 {
  String barnd;
  int year, passengerCapacity;
  double price;
  bool isElectric;
  double? maintenaceCost;

  Car_n1(
    this.barnd,
    this.isElectric,
    this.passengerCapacity,
    this.price,
    this.year,
  );

  String checkElectric() => isElectric == true ? "electric" : "notelectric";
  bool checkYear() => year >= 1890 && year <= 2025 ? true : false;
  double calMaintCost() => 0.1 * price;

  gitCarInfo() {
    print("\n****the information are:****");
    print("The brand is : $barnd,");
    if (checkYear() == true)
      print("the issued in $year");
    else
      print("the issue year is not true,");
    print("its passenger capacity is $passengerCapacity,");
    print("its price is $price,");
    if (checkElectric() == "electric")
      print("this brand is electric,");
    else
      print("this brand is not electric,");
    print("and its maintenace cost is ${calMaintCost()}.\n");
  }
}
