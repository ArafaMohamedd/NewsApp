import 'package:bloc/bloc.dart';
import 'package:news_app/Models/Data/get_new_model.dart';
import 'package:news_app/Models/Repository/get_new_repo.dart';
part 'get_news_state.dart';

class GetNewsCubit extends Cubit<GetNewsState> {
  GetNewsCubit() : super(GetNewsInitial());

  GetNewsRepo newsRepo = GetNewsRepo();

  getNews() async {
    emit(GetNewsLoading());

    try {
      final value = await newsRepo.getNews();
      if (value != null) {
        emit(GetNewsSuccess(response: value));
      } else {
        emit(GetNewsError());
      }
    } catch (error) {
      emit(GetNewsError());
    }
  }
}
