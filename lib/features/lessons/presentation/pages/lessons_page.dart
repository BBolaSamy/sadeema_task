import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/atoms/skeleton.dart';

import '../bloc/lessons_bloc.dart';

class LessonsPage extends StatelessWidget {
  final int subjectId;
  const LessonsPage({super.key, required this.subjectId});

  @override
  Widget build(BuildContext context) {
    context.read<LessonsBloc>().add(LoadLessons(subjectId));
    return Scaffold(
      appBar: AppBar(title: const Text('Lessons')),
      body: BlocBuilder<LessonsBloc, LessonsState>(
        builder: (context, state) {
          if (state.loading) {
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemBuilder: (_, __) => const _LessonSkeleton(),
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemCount: 8,
            );
          }
          if (state.error != null) return Center(child: Text(state.error!));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) => ListTile(
              title: Text(state.lessons[index].title),
              subtitle: state.lessons[index].description != null ? Text(state.lessons[index].description!) : null,
              trailing: state.lessons[index].progress != null
                  ? SizedBox(width: 120, child: LinearProgressIndicator(value: state.lessons[index].progress))
                  : null,
              onTap: () => context.go('/quiz?lessonId=${state.lessons[index].id}'),
            ),
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemCount: state.lessons.length,
          );
        },
      ),
    );
  }
}

class _LessonSkeleton extends StatelessWidget {
  const _LessonSkeleton();
  @override
  Widget build(BuildContext context) {
    return const ListTile(
      title: SkeletonBox(width: 200),
      subtitle: Padding(padding: EdgeInsets.only(top: 6), child: SkeletonBox(width: 260, height: 12)),
    );
  }
}


