import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/subject.dart';
import '../bloc/subjects_bloc.dart';
import '../../../../core/theme/atoms/skeleton.dart';

class SubjectsPage extends StatelessWidget {
  final int childId;
  final int termId;
  final int pathId;
  const SubjectsPage({super.key, required this.childId, required this.termId, required this.pathId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Subjects')),
      body: BlocBuilder<SubjectsBloc, SubjectsState>(
        builder: (context, state) {
          if (state.loading) {
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemBuilder: (_, __) => const _SubjectSkeleton(),
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemCount: 6,
            );
          }
          if (state.error != null) return Center(child: Text(state.error!));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) => _SubjectTile(subject: state.subjects[index]),
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemCount: state.subjects.length,
          );
        },
      ),
    );
  }
}

class _SubjectTile extends StatelessWidget {
  final Subject subject;
  const _SubjectTile({required this.subject});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () => context.go('/lessons?subjectId=${subject.id}'),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 64,
              width: 64,
              child: subject.imageUrl == null
                  ? const Icon(Icons.book)
                  : CachedNetworkImage(
                      imageUrl: subject.imageUrl!,
                      fit: BoxFit.cover,
                      fadeInDuration: const Duration(milliseconds: 200),
                      memCacheHeight: 256,
                      memCacheWidth: 256,
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(subject.name, style: Theme.of(context).textTheme.titleMedium),
                  if (subject.description != null) Text(subject.description!),
                  if (subject.progress != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: LinearProgressIndicator(value: subject.progress!.clamp(0, 1)),
                    ),
                  if (subject.difficulty != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Wrap(spacing: 6, children: [Chip(label: Text('Difficulty: ${subject.difficulty}'))]),
                    ),
                  if (subject.customFields.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: subject.customFields.entries
                            .map((e) => Chip(label: Text('${e.key}: ${e.value}')))
                            .toList(),
                      ),
                    ),
                ],
              ),
            )
          ],
        ),
      ),
    ));
  }
}

class _SubjectSkeleton extends StatelessWidget {
  const _SubjectSkeleton();
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: const [
            SizedBox(height: 64, width: 64, child: SkeletonBox()),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonBox(width: 180, height: 16),
                  SizedBox(height: 8),
                  SkeletonBox(width: 260, height: 12),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}


