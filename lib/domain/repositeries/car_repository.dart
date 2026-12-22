import '../../data/models/car.dart';

abstract class CarRepository {
  Future<List<Car>> fetchCars();
  Future<void> addCar(Car car);
}
