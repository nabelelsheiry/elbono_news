
import 'package:dio/dio.dart';
import 'package:elbono_news/api/api_constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ApiClint {
   static  final Dio dio = Dio(
     BaseOptions(
       baseUrl: "https://newsapi.org/v2/",
       queryParameters: {
         "apiKey": ApiConstants.apiKey
       }
     )
   )..interceptors.add(PrettyDioLogger());
}