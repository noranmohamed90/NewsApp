import 'package:dio/dio.dart';
import 'package:newsapp/models/article_model.dart';

class NewsService{

  final Dio dio;
  NewsService(this.dio);


    Future <List<ArticleModel>> generalNew ({required String category}) async{
     try {
  var response = await dio.get(
   'https://newsdata.io/api/1/latest?apikey=pub_518777f220daaac96c120b13cc372e94cbc9d&country=us&category=$category');
  Map<String,dynamic> jsonData = response.data;
   List<dynamic> articles = jsonData['results'];
  
    List <ArticleModel> articleList=[];
  
  
    for(var article in articles){
      ArticleModel articleModel = 
      ArticleModel(image: article['image_url'],
       title: article['title'],
        description: article[ 'description'], 
        );
        ////source: Source(id: article['source']['id'], name: article['Source']['name'])
  
   
       articleList.add(articleModel);  
    }
         //  print(articleList);
  
     return articleList;
}  catch (e) {
  return [];
}
    }
   
}
     //List<Map<String,dynamic>> articles = jsonData['articles'] as List<Map<String,dynamic>>;
     /*for (var article in articles) {
      print(article['author']);*/
       
     
     // print(jsonData[articles]);
   

  
