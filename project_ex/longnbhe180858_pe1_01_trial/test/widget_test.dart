import 'package:flutter_test/flutter_test.dart';
import 'package:prm393_m_bl5_he180858_vehiclemgtapp/entity/he180858_vehicle.dart';

void main() {
  test('Vehicle can be converted to a database map', () {
    const vehicle = HE180858Vehicle(
      plateNo: '29A-29232',
      vehicleOwner: 'Nguyen Van Hoang',
      type: 'Truck',
      price: 123,
    );

    final map = vehicle.toMap();

    expect(map['Plate_No'], '29A-29232');
    expect(map['Vehicle_Owner'], 'Nguyen Van Hoang');
    expect(map['Type'], 'Truck');
    expect(map['Price'], 123);
  });
}
