import 'package:car_rental_app/data/data_repositeries/car_repositry_imp.dart';
import 'package:car_rental_app/data/datasources/firebase_car_data_source.dart';
import 'package:car_rental_app/domain/repositeries/car_repository.dart';
import 'package:car_rental_app/domain/usecase/add_cars.dart';
import 'package:car_rental_app/domain/usecase/get_cars.dart';
import 'package:car_rental_app/presentation/bloc/car_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance; // ✅ top-level singleton

void initInjection() {
  // 1️⃣ Firebase & DataSource
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  sl.registerLazySingleton<FirebaseCarDataSource>(
    () => FirebaseCarDataSource(firestore: sl<FirebaseFirestore>()),
  );

  // 2️⃣ Repository
  sl.registerLazySingleton<CarRepository>(
    () => CarRepositoryImpl(sl<FirebaseCarDataSource>()),
  );

  // 3️⃣ UseCases
  sl.registerLazySingleton<AllCars>(() => AllCars(sl<CarRepository>()));
  sl.registerLazySingleton<AddCarN>(() => AddCarN(sl<CarRepository>()));

  // 4️⃣ Bloc
  sl.registerFactory<CarBloc>(
    () => CarBloc(getCarsUseCase: sl<AllCars>(), addCarUseCase: sl<AddCarN>()),
  );
}
