import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'size_state.dart';

class SizeCubit extends Cubit<String> {
  SizeCubit() : super("");

  void SetSize(String size) {
    emit(size);
  }
}
