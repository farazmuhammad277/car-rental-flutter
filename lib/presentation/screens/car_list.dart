import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/car.dart';
import '../../domain/usecase/add_cars.dart';
import '../../domain/usecase/get_cars.dart';
import '../../injection_container.dart';
import '../bloc/car_bloc.dart';
import '../bloc/car_event.dart';
import '../bloc/car_state.dart';
import '../widgets/car_card.dart';

class CarListScreen extends StatelessWidget {
  const CarListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CarBloc(
        getCarsUseCase: sl<AllCars>(), // ✅ use sl instead of getIt
        addCarUseCase: sl<AddCarN>(), // ✅ use sl instead of getIt
      )..add(LoadCars()), // automatically load cars
      child: Scaffold(
        appBar: AppBar(
          title: const Center(child: Text("Choose Your Car")),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        body: BlocBuilder<CarBloc, CarState>(
          builder: (context, state) {
            if (state.listStatus == ListStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.listStatus == ListStatus.failure) {
              return Center(child: Text(state.message ?? "Error loading cars"));
            } else if (state.listStatus == ListStatus.success &&
                state.cars != null &&
                state.cars!.isNotEmpty) {
              return ListView.builder(
                itemCount: state.cars!.length,
                itemBuilder: (context, index) {
                  final car = state.cars![index];
                  return CarCard(car: car);
                },
              );
            } else {
              return const Center(child: Text("No cars available"));
            }
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            final car = Car(
              model: "Fortuner GR",
              distance: 870,
              fuelCapacity: 50,
              pricePerHour: 45,
            );
            context.read<CarBloc>().add(AddCars(car));
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
