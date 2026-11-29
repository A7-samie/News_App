// ignore: deprecated_member_use
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';
import 'package:news_app/features/home_screen/models/top_headlines_model.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsScreen extends StatelessWidget {
  final Article details;

  late final String url = "${details.url}";
  final String linkTitle = "linkTitle".tr();
  DetailsScreen({super.key, required this.details});
  // ignore: strict_top_level_inference
  openUrl() async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('تعذر فتح الرابط: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "details".tr(),
          style: AppTextStyles.black14SemiBold.copyWith(fontSize: 25),
        ),
      ),
      // ignore: sized_box_for_whitespace
      body: Container(
        color: Colors.amber,
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            SizedBox(
              width: 430.w,
              height: 300.h,
              child: CachedNetworkImage(
                imageUrl: details.urlToImage ?? "https://static.toiimg.com/photo/msid-109960309/109960309.jpg",
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              top: 250.h,
              right: 0,
              left: 0,
              child: Container(
                padding: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.7,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24.r),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        details.title ?? "notFound".tr(),
                        style: AppTextStyles.titlesStyles.copyWith(
                          fontSize: 18.sp,
                          color: Colors.black,
                        ),
                      ),
                      HeightSpace(8),
                      Text(
                        "${details.author} . ${DateFormat('yyyy-MM-dd – kk:mm').format(details.publishedAt!)}",
                        style: AppTextStyles.grey14Regular.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      HeightSpace(24.h),
                      SizedBox(
                        child: Text(
                          details.description ?? "notFound".tr(),
                          style: AppTextStyles.titlesStyles.copyWith(
                            fontSize: 18.sp,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: openUrl,
                        child: Text(
                          // ignore: unnecessary_string_interpolations
                          "$linkTitle",
                          style: AppTextStyles.titlesStyles.copyWith(
                            fontSize: 18.sp,
                            color: Colors.black54,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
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
