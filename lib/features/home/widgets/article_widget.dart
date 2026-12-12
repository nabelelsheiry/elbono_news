import 'package:cached_network_image/cached_network_image.dart';
import 'package:elbono_news/api/article_dm.dart';
import 'package:elbono_news/core/healpers/app_colors.dart';
import 'package:elbono_news/core/healpers/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeago/timeago.dart';

class ArticleWidget extends StatelessWidget {
  final Articles article;
  const ArticleWidget({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    var date = DateTime.parse(article.publishedAt??"");
    return Container(
      // height: ,
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.black, width: 1),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: CachedNetworkImage(
              imageUrl: article.urlToImage??"",
              errorWidget: (context, url, error) => Icon(Icons.error,color: Colors.red,),
              placeholder: (context, url) => Center(child: CircularProgressIndicator()),
              height: 200.h,
              width: double.infinity,
              fit: BoxFit.fitWidth,
            ),
          ),
          Text(article.title ?? "",style: AppTextStyles.newsHeadline,maxLines: 2,overflow: TextOverflow.ellipsis),
          Row(children: [
            if (article.author != null) SizedBox(width: 200.w,child: Text("By: ${article.author}", style: AppTextStyles.newsAuthorAndTime,maxLines: 1,overflow: TextOverflow.ellipsis)),
            Spacer(),
            if (article.publishedAt != null)
              Text(format(date), style: AppTextStyles.newsAuthorAndTime),
          ])

        ],
      ),
    );
  }
}

