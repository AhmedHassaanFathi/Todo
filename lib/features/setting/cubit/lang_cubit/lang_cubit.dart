import 'package:flutter_bloc/flutter_bloc.dart';
import 'lang_state.dart';

class LangCubit extends Cubit<LangState> {
  bool isArbic = true;
  LangCubit() : super(LangInitial());
  static LangCubit get(context) => BlocProvider.of(context);
  void switchLang() {
    isArbic = !isArbic;
    emit(SwitchLangState());
  }
}
