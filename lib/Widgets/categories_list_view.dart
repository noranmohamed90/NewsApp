import 'package:flutter/material.dart';
import 'package:newsapp/Widgets/category_card.dart';
import 'package:newsapp/models/Categry_Model.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({
    super.key,
  });

  final List<CategryModel>categries = const [
    CategryModel(image: 'assets/business.jpg', categoryName:'business'),
    CategryModel(image: 'assets/entertaiment.avif', categoryName:'entertainment'),
    CategryModel(image: 'assets/health.avif', categoryName:'health'),
    CategryModel(image: 'assets/science.avif', categoryName:'science'),
    CategryModel(image: 'assets/sports.jpg', categoryName:'sports'),
    CategryModel(image: 'assets/technology.jpeg', categoryName:'technology'),
    CategryModel(image: 'assets/general.jpg', categoryName:'top'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:100 ,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categries.length,
        itemBuilder: (context,index) {
          return  CategoryCard(
            category: categries [index]
          );
        }
        
      ),
    );
  }
}