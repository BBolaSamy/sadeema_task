import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/lesson.dart';
import '../../domain/usecases/get_lessons.dart';

part 'lessons_event.dart';
part 'lessons_state.dart';

@injectable
class LessonsBloc extends Bloc<LessonsEvent, LessonsState> {
  final GetLessons _getLessons;
  LessonsBloc(this._getLessons) : super(const LessonsState.initial()) {
    on<LoadLessons>(_onLoad);
  }

  Future<void> _onLoad(LoadLessons event, Emitter<LessonsState> emit) async {
    emit(state.copyWith(loading: true, error: null));
    final res = await _getLessons(event.subjectId);
    res.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (lessons) => emit(state.copyWith(loading: false, lessons: lessons)),
    );
  }
}


