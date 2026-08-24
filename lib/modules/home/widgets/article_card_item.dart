import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../models/article.dart';

class ArticleCardItem  extends StatelessWidget{

  final Article article;
  const ArticleCardItem({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.black,
        )
      ),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          CachedNetworkImage(
            imageUrl: article.urlToImage,
            imageBuilder: (context, imageProvider) => Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            placeholder: (context, url) => SizedBox(
                height: 220,
                width: double.infinity,
                child: Center(child: CircularProgressIndicator())),
            errorWidget: (context, url, error) => SizedBox(
                height: 220,
                width: double.infinity,
                child: Icon(Icons.error, size: 50,),
            ),
          ),
          Text(
            article.title,
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.2,
            )
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "By ${article.author}",
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.secondaryText,
                )
              ),
              Text(
                article.publishedAt,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.secondaryText,
                )
              ),
            ],
          )
        ],
      )
    );
  }
}