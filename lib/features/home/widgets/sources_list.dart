import 'package:elbono_news/api/api_clint.dart';
import 'package:elbono_news/api/api_manager.dart';
import 'package:elbono_news/api/source_dm.dart';
import 'package:elbono_news/features/category/models/category_model.dart';
import 'package:elbono_news/features/home/widgets/sources_loading_widget.dart';
import 'package:flutter/material.dart';

class SourcesList extends StatelessWidget {
  final CategoryModel model;
  const SourcesList({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourceDm>(
        future: ApiManager(dio: ApiClint.dio).getSources(model.name),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return SourcesLoadingWidget();
          }
          if(snapshot.hasError){
            return ErrorWidget(snapshot.error.toString());
          }
          if(snapshot.hasData){
            var sources = snapshot.data!.sources;
            return TabBar(
                tabs: sources!.map((element){
                  return Tab(
                    text: element.name,
                  );
                }).toList(),
              dividerColor: Colors.transparent,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorAnimation: TabIndicatorAnimation.linear,
            );

            }
            return Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ));
          }
        );
  }

}

