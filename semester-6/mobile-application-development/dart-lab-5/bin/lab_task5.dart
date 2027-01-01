class Vehicle {
  int? vehicleID;
  String? make;
  DateTime? modelYear;

  Vehicle({this.vehicleID, this.make, this.modelYear});
}

class Car extends Vehicle{
  double? milage;
  String? fuelType;
  List<Map<DateTime, double>>? serviceRecords;

  Car({int? vehicleID, String? make, DateTime? modelYear, this.milage, this.fuelType, this.serviceRecords})
      : super(vehicleID: vehicleID, make: make, modelYear: modelYear);

  double totalServiceCost(){
    return 0;
  }
}

class Truck extends Vehicle{
  double? payloadCapacity;
  String? axles;
  List<Map<int, String>>? deliveries;
  Truck({int? vehicleID, String? make, DateTime? modelYear, this.payloadCapacity, this.axles, this.deliveries})
      : super(vehicleID: vehicleID, make: make, modelYear: modelYear);
}
