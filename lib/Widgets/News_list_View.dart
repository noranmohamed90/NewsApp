
import 'package:flutter/material.dart';
import 'package:newsapp/Widgets/catergory_column.dart';
import 'package:newsapp/models/article_model.dart';

// ignore: must_be_immutable
class NewsListView extends StatelessWidget {
   NewsListView({super.key,required this.articles});

  List<ArticleModel> articles;
  
  @override
  Widget build(BuildContext context) {
    return SliverList (delegate: SliverChildBuilderDelegate(
                childCount: articles.length,
                (context, index) {
                return  Padding(
                  padding:  const  EdgeInsets.only(bottom: 25),
                  child: NewsTile(
                    articleModel: articles[index],
                  ),
                );
              },));
     
  }
}








//NewListView