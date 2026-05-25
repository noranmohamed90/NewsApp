import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
//import 'package:newsapp/Widgets/News_list_View.dart';
import 'package:newsapp/Widgets/categories_list_view.dart';
import 'package:newsapp/Widgets/news_list_view_builder.dart';
//import 'package:newsapp/Widgets/catergory_column.dart';
//import 'package:newsapp/Widgets/category_card.dart';


class ViewScreen extends StatelessWidget {
  const ViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("News",style: TextStyle(
                color: Colors.black,fontSize: 30,fontWeight: FontWeight.bold
              ),),Text("Cloud",style: TextStyle(
                color: Colors.orange,fontSize: 30,fontWeight: FontWeight.bold
              )),
            ],
          ) ),
          body: const   Padding(
            padding:  EdgeInsets.symmetric(horizontal: 25),
            child:   CustomScrollView(
              physics: BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child:CategoriesListView()),
              SliverToBoxAdapter(child:SizedBox(height: 25,)),
              newsListViewBuilder(
                 category:'top',
              )
          
            ],
          )
      )  );
          }
         
    
  }












