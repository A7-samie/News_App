import 'package:easy_localization/easy_localization.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';
import 'package:news_app/features/home_screen/cubit/home_cubit.dart';
import 'package:news_app/features/home_screen/cubit/home_state.dart';
import 'package:news_app/features/home_screen/models/top_headlines_model.dart';
import 'package:news_app/features/home_screen/search_results_screen/widget/search_widget.dart';
import 'package:news_app/features/home_screen/widgets/article_card_widget.dart';
import 'package:news_app/features/home_screen/widgets/custom_category_item_widget.dart';
import 'package:news_app/features/home_screen/widgets/top_headline_item_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool lung = false;
  bool search = false;

  @override
  void initState() {
    context.read<HomeCubit>().getTopHeadLines();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffE9EEFA),
        toolbarHeight: 90.h,
        title: Text("explore".tr(), style: AppTextStyles.titlesStyles),
        actions: [
          search ? SizedBox.shrink() : SearchWidget(),

          InkWell(
            onTap: () {
              if (context.locale.languageCode == "en") {
                context.setLocale(Locale("ar"));
              } else {
                context.setLocale(Locale("en"));
              }
              AppConstants.langueg = context.locale.languageCode;
              setState(() {
                lung = !lung;
              });
            },
            child: Text(
              lung ? "AR" : "EN",
              style: AppTextStyles.black14SemiBold.copyWith(fontSize: 16),
            ),
          ),
          WidthSpace(10.w),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is loadingTopHeadLinesState) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          } else if (state is ErrorTopHeadLinesState) {
            return Center(child: Text(state.error));
          } else if (state is SuccessTopHeadLinesState) {
            ArticleModel topHeadLinesModel = state.topHeadLinesModel;
            return Column(
              children: [
                const HeightSpace(16),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 32.w),
                  child: SizedBox(
                    height: 40.h,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: BouncingScrollPhysics(),
                      children: [
                        CustomCategoryItemWidget(
                          ontap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoutes.searchResultScreen,
                              extra: "travel".tr(),
                            );
                          },
                          title: "travel".tr(),
                        ),
                        CustomCategoryItemWidget(
                          ontap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoutes.searchResultScreen,
                              extra: "technology".tr(),
                            );
                          },
                          title: "technology".tr(),
                        ),
                        CustomCategoryItemWidget(
                          ontap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoutes.searchResultScreen,
                              extra: "business".tr(),
                            );
                          },
                          title: "business".tr(),
                        ),
                        CustomCategoryItemWidget(
                          ontap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoutes.searchResultScreen,
                              extra: "entertainment".tr(),
                            );
                          },
                          title: "entertainment".tr(),
                        ),
                      ],
                    ),
                  ),
                ),
                const HeightSpace(24),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.w),
                  child: Column(
                    children: [
                      TopHeadlineItemWidget(
                        imageUrl: topHeadLinesModel.articles![0].urlToImage ?? "https://static.toiimg.com/photo/msid-109960309/109960309.jpg",
                        title: topHeadLinesModel.articles![0].title ?? "",
                        authorName: topHeadLinesModel.articles![0].author ?? "",
                        date: DateFormat(
                          'yyyy-MM-dd – kk:mm',
                        ).format(topHeadLinesModel.articles![0].publishedAt!),
                      ),
                    ],
                  ),
                ),
                const HeightSpace(24),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32.w),
                    child: ListView.builder(
                      itemCount: topHeadLinesModel.articles!.length,
                      itemBuilder: (context, index) {
                        Article article = topHeadLinesModel.articles![index];
                        return ArticleCardWidget(article: article);
                      },
                    ),
                  ),
                ),
              ],
            );
          } else {
            // ignore: avoid_unnecessary_containers
            return Container(child: const Center(child: Text("No Data")));
          }
        },
      ),
    );
  }
}
