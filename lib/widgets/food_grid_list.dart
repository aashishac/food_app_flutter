import 'package:flutter/material.dart';
import 'package:food_app/constants/image_constants.dart';
import 'package:food_app/models/food.dart';
import 'package:food_app/widgets/custom_card.dart';

class FoodGridList extends StatelessWidget {
  const FoodGridList({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 4,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 10,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        return CustomCard(
          food: Food(
            title: 'Hamburger',
            subTitle: "Wendy's Burger",
            imagePath: ImageConstants.cheeseburger,
            rating: 4.9,
            price: 8.99,
            description: "description",
          ),
        );
      },
    );
  }
}
