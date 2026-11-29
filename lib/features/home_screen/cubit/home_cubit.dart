import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home_screen/cubit/home_state.dart';
import 'package:news_app/features/home_screen/repo/home_repo.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final HomeRepo homeRepo = HomeRepo();

  void getTopHeadLines() async {
    emit(loadingTopHeadLinesState());
    try {
      final response = await homeRepo.getTopHeadlineArticle();
      emit(SuccessTopHeadLinesState(response));
    } catch (e) {
      emit(ErrorTopHeadLinesState(e.toString()));
    }
  }
}
