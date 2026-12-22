import 'package:car_rental_app/data/datasources/firebase_car_data_source.dart';
import 'package:car_rental_app/data/models/car.dart';
import 'package:car_rental_app/domain/repositeries/car_repository.dart';

// class CarRepositryImp implements CarRepository {
//   final FirebaseCarDataSource dataSource;
//
//   CarRepositryImp(this.dataSource);
//
//   @override
//   Future<List<Car>> fetchcars() {
//     return dataSource.getCars();
//   }
// }

class CarRepositoryImpl implements CarRepository {
  final FirebaseCarDataSource dataSource;
  CarRepositoryImpl(this.dataSource);
  @override
  Future<List<Car>> fetchCars() {
    return dataSource.getCars();
  }

  @override
  Future<void> addCar(Car car) {
    return dataSource.addCars(car);
  }
}
