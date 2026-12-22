import 'package:flutter/material.dart';

import '../../data/models/car.dart';

class MoreCarCard extends StatelessWidget {
  final Car car;
  const MoreCarCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    car.model,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 5),
                  Row(
                    children: [
                      Icon(
                        Icons.directions_car,
                        color: Colors.yellow,
                        size: 16,
                      ),
                      SizedBox(width: 5),
                      Text(
                        ">${car.distance} km ",
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                      Icon(Icons.battery_full, color: Colors.green, size: 16),
                      SizedBox(width: 5),
                      Text(
                        "${car.fuelCapacity.toString()}  ",
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
              Icon(Icons.arrow_forward, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
