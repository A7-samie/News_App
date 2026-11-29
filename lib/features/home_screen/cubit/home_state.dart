import 'package:news_app/features/home_screen/models/top_headlines_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

// ignore: camel_case_types
class loadingTopHeadLinesState extends HomeState {}

class SuccessTopHeadLinesState extends HomeState {
  final ArticleModel topHeadLinesModel;

  SuccessTopHeadLinesState(this.topHeadLinesModel);
}

class ErrorTopHeadLinesState extends HomeState {
  final String error;

  ErrorTopHeadLinesState(this.error);
}
