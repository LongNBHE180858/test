class HE180858Vehicle {
  final String plateNo;
  final String vehicleOwner;
  final String type;
  final double price;

  const HE180858Vehicle({
    required this.plateNo,
    required this.vehicleOwner,
    required this.type,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'Plate_No': plateNo,
      'Vehicle_Owner': vehicleOwner,
      'Type': type,
      'Price': price,
    };
  }

  factory HE180858Vehicle.fromMap(Map<String, dynamic> map) {
    return HE180858Vehicle(
      plateNo: map['Plate_No'] as String,
      vehicleOwner: map['Vehicle_Owner'] as String,
      type: map['Type'] as String,
      price: (map['Price'] as num).toDouble(),
    );
  }
}
