import 'package:flutter/material.dart';
import 'package:newsapp/Widgets/news_list_view_builder.dart';

class CategryView extends StatelessWidget {
  const CategryView({super.key, required this.category});
  final String category;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: CustomScrollView(
        slivers: [
          newsListViewBuilder(
            category: category)
        ],
      )
    );
  }
}