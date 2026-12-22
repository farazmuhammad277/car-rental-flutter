import 'package:car_rental_app/domain/repositeries/car_repository.dart';

import '../../data/models/car.dart';

class AllCars {
  final CarRepository carRepository;
  AllCars(this.carRepository);
  Future<List<Car>> call() {
    return carRepository.fetchCars();
  }
}
