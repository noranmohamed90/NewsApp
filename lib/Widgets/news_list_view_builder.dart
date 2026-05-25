import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Services/news_service.dart';
import 'package:newsapp/Widgets/News_list_View.dart';
import 'package:newsapp/models/article_model.dart';


class newsListViewBuilder extends StatefulWidget {
  const newsListViewBuilder({super.key, required this.category});

  final String category;
  @override
  State<newsListViewBuilder> createState() => _newsListViewBuilderState();
}
class _newsListViewBuilderState extends State<newsListViewBuilder> {

 var futureData;
  @override
  void initState() {
    super.initState();
    futureData = NewsService(Dio()).generalNew(category: widget.category);
  }

   @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future:futureData ,
      builder: (context,snapshot){
      if(snapshot.hasData){
      return NewsListView(
        articles: snapshot.data!);
      }else if(snapshot.hasError){
        return  const SliverToBoxAdapter(
          child: Text('Error, Try Later'),);
      } else{
        return const  SliverFillRemaining(
          child:  Center(child:
           CircularProgressIndicator(),),);

      }
     });
 
}
}


//newsListViewBuilder
/* isLoading? const  SliverFillRemaining(child:  Center(child: CircularProgressIndicator())):
    articles.isNotEmpty? NewsListView(
      articles: articles,)
      :SliverToBoxAdapter(child: Text('Error, Try Later'),); */