import 'package:equatable/equatable.dart';

import '../../data/models/car.dart';

abstract class CarEvent extends Equatable {
  const CarEvent();
}

class LoadCars extends CarEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AddCars extends CarEvent {
  final Car car;
  AddCars(this.car);
  @override
  // TODO: implement props
  List<Object?> get props => [car];
}
