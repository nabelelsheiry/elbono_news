import 'package:elbono_news/api/api_clint.dart';
import 'package:elbono_news/api/api_manager.dart';
import 'package:elbono_news/api/article_dm.dart';
import 'package:elbono_news/features/home/widgets/article_widget.dart';
import 'package:elbono_news/features/home/widgets/articles_loading_widget.dart';
import 'package:flutter/material.dart';

class ArticleList extends StatelessWidget {
  final String sourceId;
  const ArticleList({super.key, required this.sourceId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ArticleDm>(
        future: ApiManager(dio: ApiClint.dio).getArticles(sourceId),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return ArticlesLoadingWidget();
          }
          if(snapshot.hasError){
            return ErrorWidget(snapshot.error.toString());
          }
          if(snapshot.hasData){
            var articles = snapshot.data!.articles;
            return buildArticlesListView(articles!);
          }
          else{
            return Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ));
          }
        },);
  }
  Widget buildArticlesListView(List<Articles> articles) {
    if (articles.isEmpty) {
      return Center(
        child: Text("No articles found"),
      );
    }
    return ListView.builder(
        itemCount: articles.length,
        itemBuilder: (context, index) =>
            ArticleWidget(article: articles[index]));
  }
}
