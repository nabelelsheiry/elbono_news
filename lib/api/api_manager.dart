
import 'package:dio/dio.dart';
import 'package:elbono_news/api/api_constants.dart';
import 'package:elbono_news/api/article_dm.dart';
import 'package:elbono_news/api/source_dm.dart';

class ApiManager {
  final Dio _dio;
  ApiManager({required this._dio});

  Future<SourceDm> getSources (String category)async{
      final response = await _dio.get(EndPoints.sourcesEndPoint,queryParameters: {
        "category":category
      });
      var json = response.data;
      return SourceDm.fromJson(json);
  }
  Future<ArticleDm> getArticles (String sourceId)async{
    final response = await _dio.get(EndPoints.articlesEndPoint,queryParameters: {
      "sources": sourceId
    });
    var json = response.data ;
    return ArticleDm.fromJson(json);
  }
}