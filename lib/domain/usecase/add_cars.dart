import 'package:car_rental_app/data/models/car.dart';

import '../repositeries/car_repository.dart';

class AddCarN {
  final CarRepository carRepository;
  AddCarN(this.carRepository);
  Future<void> call(Car car) {
    return carRepository.addCar(car);
  }
}
