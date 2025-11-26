import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/meal.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  MealCard({required this.meal});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Expanded(child: CachedNetworkImage(imageUrl: meal.thumb, fit: BoxFit.cover)),
          Padding(
            padding: EdgeInsets.all(6),
            child: Text(meal.name, textAlign: TextAlign.center),
          )
        ],
      ),
    );
  }
}
