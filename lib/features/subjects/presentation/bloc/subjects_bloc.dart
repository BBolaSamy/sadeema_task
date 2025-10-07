import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/subject.dart';
import '../../domain/usecases/get_subjects.dart';

part 'subjects_event.dart';
part 'subjects_state.dart';

@injectable
class SubjectsBloc extends Bloc<SubjectsEvent, SubjectsState> {
  final GetSubjects _getSubjects;
  SubjectsBloc(this._getSubjects) : super(const SubjectsState.initial()) {
    on<LoadSubjects>(_onLoad);
  }

  Future<void> _onLoad(LoadSubjects event, Emitter<SubjectsState> emit) async {
    emit(state.copyWith(loading: true, error: null));
    final res = await _getSubjects(childId: event.childId, termId: event.termId, pathId: event.pathId);
    res.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (subjects) => emit(state.copyWith(loading: false, subjects: subjects)),
    );
  }
}


