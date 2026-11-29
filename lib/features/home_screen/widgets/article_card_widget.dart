import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';
import 'package:news_app/features/home_screen/models/top_headlines_model.dart';

class ArticleCardWidget extends StatelessWidget {
  final Article article;
  const ArticleCardWidget({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: InkWell(
        onTap: () {
          GoRouter.of(context)
              .pushNamed(AppRoutes.detailsScreen, extra: article);
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 238.w,
                  child: Text(
                    article.title ?? "notFound".tr(),
                    maxLines: 2,
                    style: AppTextStyles.titlesStyles.copyWith(
                      fontSize: 18.sp,
                      color: Colors.black,
                    ),
                  ),
                ),
                const HeightSpace(8),
                SizedBox(
                  width: 238.w,
                  child: Text(
                    "${article.author} . ${article.publishedAt}",
                    style: AppTextStyles.grey14Regular.copyWith(),
                  ),
                ),
              ],
            ),
            SizedBox(
              width: 112.w,
              height: 80.h,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: CachedNetworkImage(
                  imageUrl: article.urlToImage ?? "https://static.toiimg.com/photo/msid-109960309/109960309.jpg",

                  height: 206.h,
                  fit: BoxFit.fill,

                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) => Container(
                    height: 206.h,
                    color: Colors.grey.shade200,
                    alignment: Alignment.center,
                    child: Text("notFound".tr()),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
