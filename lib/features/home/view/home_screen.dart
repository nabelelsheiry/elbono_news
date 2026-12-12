import 'package:elbono_news/api/api_clint.dart';
import 'package:elbono_news/api/api_manager.dart';
import 'package:elbono_news/api/article_dm.dart';
import 'package:elbono_news/api/source_dm.dart';
import 'package:elbono_news/features/category/models/category_model.dart';
import 'package:elbono_news/features/home/widgets/article_list.dart';
import 'package:elbono_news/features/home/widgets/sources_list.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomeScreen extends StatefulWidget {
  final CategoryModel model;
  const HomeScreen({super.key, required this.model});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Sources> sources = [];
  Future<void> getSources ()async{
    var response = await ApiManager(dio: ApiClint.dio).getSources(widget.model.name);
    sources = response.sources?? [];
    setState(() {
    });
  }
  List<Articles> articles = [];
  Future<void> getArticles() async {
    var response = await ApiManager(dio: ApiClint.dio)
        .getArticles("ABC News");
    setState(() {
      articles = response.articles ?? [];
    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getSources();
  }
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sources.length,
      child: Scaffold(
        drawer: const Drawer(),
        appBar: AppBar(
          title:  Text(widget.model.name),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {
                // TODO: Implement search action
              },
              icon: const Icon(Icons.search, size: 24),
            ),
            const Gap(8),
          ],
        ),
        body: buildTabBar(sources,widget.model)
        ),
    );
  }
  Widget buildTabBar(List<Sources> sources, CategoryModel model){
    var articles = sources.map((element)=> ArticleList(sourceId: element.id??"")).toList();
    return DefaultTabController(
      length: articles.length,
      child: Column(
        children: [
          SourcesList(model: model ),
          Expanded(
              child: TabBarView(children: articles)
          )
        ],
      ),
    );
  }
}


