import 'package:flutter/material.dart';
import 'package:food_app/models/food.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.food});
  final Food food;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Image.asset(food.imagePath),
          Positioned(
            bottom: 8,
            left: 11,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(food.title),
                Text(food.subTitle),

                SizedBox(
                  width: 220 - 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(food.rating.toString()),
                      Icon(Icons.favorite_border_outlined),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
