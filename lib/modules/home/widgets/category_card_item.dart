
import 'package:flutter/material.dart';
import 'package:news_app_19/core/theme/app_colors.dart';
import 'package:news_app_19/models/category_model.dart';

class CategoryCardItem extends StatelessWidget {
  final CategoryModel categoryModel;
final int index;

  const CategoryCardItem({
    super.key,
    required this.index,
    required this.categoryModel,
  });
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      height: 195,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(24),
       image: DecorationImage(
           image: AssetImage(categoryModel.imagePath),
           fit: BoxFit.cover
       ),
      ),
      child: Directionality(
        textDirection: index % 2 == 0 ? TextDirection.rtl : TextDirection.ltr,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              categoryModel.name,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white54,
                borderRadius: BorderRadius.circular(84),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 27,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.arrow_back_ios_rounded,
                      size: 30,
                      color: AppColors.mainText,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      "View All",
                      style: theme.textTheme.headlineSmall,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}