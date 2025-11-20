import 'package:flutter/material.dart';
import 'package:food_app/constants/app_colors.dart';
import 'package:food_app/constants/app_text_style.dart';
import 'package:food_app/constants/image_constants.dart';
import 'package:food_app/extensions/capitalizefirstlowerrest.dart';
import 'package:food_app/utils/enums/filter_enum.dart';
import 'package:food_app/widgets/custom_filter_chip.dart';
import 'package:food_app/widgets/custom_text_field.dart';
import 'package:food_app/widgets/food_grid_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  int _selectedIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // app bar
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 120),
        child: Padding(
          padding: const EdgeInsets.only(left: 19, top: 28, right: 19),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // main text & slogan
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Foodgo', style: AppTextStyle.appbarMainText),
                  Text(
                    'Order your favorite food!',
                    style: AppTextStyle.appbarSloganText,
                  ),
                ],
              ),

              // profile image
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: AssetImage(ImageConstants.chickenHamburger),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: AppColors.textLight,
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0, top: 18.0, bottom: 18.0),
        child: Column(
          children: [
            Row(
              spacing: 13,
              children: [
                // search field
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 19,
                          offset: Offset(0, 4),
                          color: Color.fromARGB(213, 208, 205, 205),
                        ),
                      ],
                    ),
                    child: CustomTextField(
                      controller: _searchController,
                      hint: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Row(
                          spacing: 18,
                          children: [
                            Icon(Icons.search),
                            Text('Search', style: AppTextStyle.hintText),
                          ],
                        ),
                      ),
                      borderRadius: 20,
                    ),
                  ),
                ),

                //filter button
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/icons/settings_filter.png'),
                    ),
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ],
            ),
            SizedBox(height: 46),
            //filter chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 4,
                children: List.generate(FilterEnum.values.length, (index) {
                  final filterLabel = FilterEnum.values[index].name;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                    child: CustomFilterChip(
                      filterLabel: filterLabel.capitalizeFirstLowerRest(),
                      isSelected: _selectedIndex == index,
                    ),
                  );
                }),
              ),
            ),

            SizedBox(height: 22),
            // grid list
            Expanded(child: FoodGridList()),
          ],
        ),
      ),
    );
  }
}
