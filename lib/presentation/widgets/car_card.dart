import 'package:car_rental_app/data/models/car.dart';
import 'package:car_rental_app/presentation/screens/car_detail_screen.dart';
import 'package:flutter/material.dart';

class CarCard extends StatelessWidget {
  final Car car;
  CarCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return CarDetailScreen(car: car);
            },
          ),
        );
      },
      child: Container(
        margin: EdgeInsetsGeometry.symmetric(vertical: 15, horizontal: 35),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Image.asset("assets/images/car_image.png"),
              Text(
                car.model,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Row(
                    children: [
                      Image.asset("assets/images/gps.png"),
                      Text(
                        "${car.distance.toStringAsFixed(2)} km",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Image.asset("assets/images/pump.png"),
                      Text(
                        "${car.fuelCapacity.toStringAsFixed(2)} L",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(left: 90),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "\$${car.pricePerHour.toStringAsFixed(2)} /h",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
