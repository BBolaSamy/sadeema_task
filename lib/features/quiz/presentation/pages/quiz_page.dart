import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/atoms/skeleton.dart';

import '../bloc/quiz_bloc.dart';

class QuizPage extends StatelessWidget {
  final int lessonId;
  const QuizPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    context.read<QuizBloc>().add(LoadQuestions(lessonId));
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: BlocBuilder<QuizBloc, QuizState>(
        builder: (context, state) {
          if (state.loading) {
            return const _QuizSkeleton();
          }
          if (state.error != null) return Center(child: Text(state.error!));
          if (state.completed) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Score: ${state.correctAnswers}/${state.questions.length}',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.pop(),
                    child: const Text('Done'),
                  ),
                ],
              ),
            );
          }

          final q = state.questions[state.currentIndex];
          return Semantics(
            label: 'Quiz question',
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Question ${state.currentIndex + 1}/${state.questions.length}  •  Time: ${state.timeLeft}s',
                  ),
                  const SizedBox(height: 8),
                  if (q.imageUrl != null) ...[
                    SizedBox(
                      height: 160,
                      child: CachedNetworkImage(imageUrl: q.imageUrl!),
                    ),
                    const SizedBox(height: 8),
                  ],
                  Text(q.text, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  ...q.choices.map((c) {
                    final selected = state.selectedChoiceId == c.id;
                    Color? tileColor;
                    if (state.feedback != null) {
                      if (c.isCorrect)
                        tileColor = Colors.green.withOpacity(0.2);
                      if (selected && state.feedback == false)
                        tileColor = Colors.red.withOpacity(0.2);
                    }
                    return Card(
                      color: tileColor,
                      child: RadioListTile<int>(
                        value: c.id,
                        groupValue: state.selectedChoiceId,
                        onChanged: state.locked
                            ? null
                            : (v) => context.read<QuizBloc>().add(
                                SelectChoice(c.id),
                              ),
                        title: Text(c.text),
                      ),
                    );
                  }),
                  if (state.showExplanation && q.explanation != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: Text('Explanation: ${q.explanation!}'),
                    ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: state.locked
                              ? null
                              : () => context.read<QuizBloc>().add(
                                  const SubmitCurrent(),
                                ),
                          child: const Text('Check'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => context.read<QuizBloc>().add(
                            const NextQuestion(),
                          ),
                          child: const Text('Next'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _QuizSkeleton extends StatelessWidget {
  const _QuizSkeleton();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          SkeletonBox(width: 220),
          SizedBox(height: 12),
          SkeletonBox(height: 160),
          SizedBox(height: 12),
          SkeletonBox(width: 280),
          SizedBox(height: 12),
          SkeletonBox(),
          SizedBox(height: 8),
          SkeletonBox(),
          SizedBox(height: 8),
          SkeletonBox(),
          Spacer(),
          SkeletonBox(height: 44),
        ],
      ),
    );
  }
}
