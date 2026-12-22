import 'package:car_rental_app/data/models/car.dart';
import 'package:equatable/equatable.dart';

enum ListStatus { initial, loading, success, failure }

class CarState extends Equatable {
  final List<Car>? cars;
  final ListStatus listStatus;
  final String? message;

  const CarState({
    this.cars,
    this.listStatus = ListStatus.initial,
    this.message,
  });

  CarState copyWith({
    List<Car>? cars,
    ListStatus? listStatus,
    String? message,
  }) {
    return CarState(
      cars: cars ?? this.cars,
      listStatus: listStatus ?? this.listStatus,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [cars, listStatus, message];
}
