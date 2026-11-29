import 'package:easy_localization/easy_localization.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/widgets/custom_text_field.dart';

class SearchWidget extends StatefulWidget {
  const SearchWidget({super.key});

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  bool hideFild = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        hideFild
            ? CustomTextField(
                width: 200,
                hintText: "Search".tr(),
                onSubmitted: (value) {
                  GoRouter.of(context)
                      .pushNamed(AppRoutes.searchResultScreen, extra: value);
                },
              )
            : SizedBox.shrink(),

        IconButton(
          onPressed: () {
            setState(() {
              hideFild = !hideFild;
            });
          },
          icon: hideFild
              ? Icon(
                  Icons.close,
                  size: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff231F20),
                )
              : Icon(
                  Icons.search,
                  size: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff231F20),
                ),
        ),
      ],
    );
  }
}
