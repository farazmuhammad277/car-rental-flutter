import 'package:bloc/bloc.dart';
import 'package:car_rental_app/domain/usecase/add_cars.dart';
import 'package:car_rental_app/domain/usecase/get_cars.dart';

import 'car_event.dart';
import 'car_state.dart';

class CarBloc extends Bloc<CarEvent, CarState> {
  final AllCars getCarsUseCase;
  final AddCarN addCarUseCase;

  CarBloc({required this.getCarsUseCase, required this.addCarUseCase})
    : super(CarState()) {
    on<LoadCars>(_fetchCarsEvent);
    on<AddCars>(_addCarsEvent);
  }
  void _fetchCarsEvent(LoadCars event, Emitter<CarState> emit) async {
    emit(state.copyWith(listStatus: ListStatus.loading));
    try {
      final loadedCars = await getCarsUseCase.call();
      emit(state.copyWith(cars: loadedCars, listStatus: ListStatus.success));
    } catch (e) {
      emit(
        state.copyWith(message: e.toString(), listStatus: ListStatus.failure),
      );
    }
  }

  void _addCarsEvent(AddCars event, Emitter<CarState> emit) async {
    emit(state.copyWith(listStatus: ListStatus.loading));
    try {
      await addCarUseCase(event.car);
      final loadCars = await getCarsUseCase();
      emit(state.copyWith(cars: loadCars, listStatus: ListStatus.success));
    } catch (e) {
      emit(
        state.copyWith(message: e.toString(), listStatus: ListStatus.failure),
      );
    }
  }
}
