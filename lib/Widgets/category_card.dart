
import 'package:flutter/material.dart';
import 'package:newsapp/Screens/categry_view.dart';
import 'package:newsapp/models/Categry_Model.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key,required this.category});

  final CategryModel category;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context){
          return   CategryView(
            category: category.categoryName,
          );
        }));
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 12),
        child: Container(
                height: 100,
                width: 210 ,
                decoration: BoxDecoration(
                  image:  DecorationImage(
                    image: AssetImage(category.image),
                    fit: BoxFit.fill),
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(12)
                ),
        
        
        
              child:  Center(child: Text(category.categoryName,style:  const TextStyle(color: Colors.white),)),
              ),
      ),
    );

  }
}