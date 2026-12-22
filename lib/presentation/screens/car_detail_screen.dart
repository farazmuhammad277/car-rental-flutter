import 'package:car_rental_app/presentation/widgets/car_card.dart';
import 'package:flutter/material.dart';

import '../../data/models/car.dart';
import '../widgets/more_car_card.dart';
import 'map_detail_screen.dart';

class CarDetailScreen extends StatefulWidget {
  final Car car;

  const CarDetailScreen({super.key, required this.car});

  @override
  State<CarDetailScreen> createState() => _CarDetailScreenState();
}

class _CarDetailScreenState extends State<CarDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation animation;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    animation = Tween(begin: 1.0, end: 1.5).animate(controller)
      ..addListener(() {
        setState(() {});
      });
    controller.forward();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Icon(Icons.info), Text(" Information")],
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,

        child: Column(
          children: [
            Container(
              child: CarCard(
                car: Car(
                  model: widget.car.model,
                  distance: widget.car.distance,
                  fuelCapacity: widget.car.fuelCapacity,
                  pricePerHour: widget.car.pricePerHour,
                ),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white30,
                    blurRadius: 10,
                    spreadRadius: 5,
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.white30,
                    blurRadius: 10,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white30,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: 200,

                                child: CircleAvatar(
                                  radius: 90,
                                  backgroundImage: AssetImage(
                                    "assets/images/user.png",
                                  ),
                                ),
                              ),
                              Text(
                                "Jane Cooper",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text("\$ 4.213"),
                            ],
                          ),
                        ),

                        SizedBox(height: 20),

                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return MapDetailScreen(car: widget.car);
                                  },
                                ),
                              );
                            },
                            child: Container(
                              height: 200,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 30,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Transform.scale(
                                  scale: animation.value,
                                  alignment: Alignment.center,
                                  child: Image.asset(
                                    "assets/images/maps.png",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black87,
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),

                      child: Column(
                        children: [
                          MoreCarCard(
                            car: Car(
                              model: widget.car.model + "-1",
                              distance: widget.car.distance + 100,
                              fuelCapacity: widget.car.fuelCapacity + 100,
                              pricePerHour: widget.car.pricePerHour + 10,
                            ),
                          ),
                          Divider(thickness: 4),
                          MoreCarCard(
                            car: Car(
                              model: widget.car.model + "-2",
                              distance: widget.car.distance + 200,
                              fuelCapacity: widget.car.fuelCapacity + 200,
                              pricePerHour: widget.car.pricePerHour + 20,
                            ),
                          ),
                          Divider(thickness: 4),
                          MoreCarCard(
                            car: Car(
                              model: widget.car.model + "-3",
                              distance: widget.car.distance + 300,
                              fuelCapacity: widget.car.fuelCapacity + 300,
                              pricePerHour: widget.car.pricePerHour + 30,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
