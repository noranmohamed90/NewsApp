import 'package:flutter/material.dart';
import 'package:newsapp/models/article_model.dart';

class NewsTile extends StatelessWidget {
  const NewsTile({super.key, required this.articleModel});

  final ArticleModel articleModel;

  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisSize: MainAxisSize.min,
      children: [
      ClipRRect(
       borderRadius: BorderRadius.circular(8),
        child:  articleModel.image !=null ?Image.network(articleModel.image!,
        height: 200,
        width: double.infinity,
        fit: BoxFit.fill,
     ) :Image.asset('assets/business.jpg')
     ), 

       const SizedBox(  height: 12,   ),
         Text(articleModel.title ,
       maxLines: 2,
       overflow: TextOverflow.ellipsis,
       style: const TextStyle(fontSize: 30,
       color: Colors.black,
       fontWeight: FontWeight.bold),),
       const SizedBox(  height: 12,   ),
        Text(articleModel.description!,
       style:const  TextStyle(
        color: Colors.grey,
         fontSize: 20),
       )

      ],


    );

  }
}




/*child:  articleModel.image !=null ?Image.network(articleModel.image!,
        height: 200,
        width: double.infinity,
        fit: BoxFit.fill,
     ) :Image.asset('assets/business.jpg')
     ), */