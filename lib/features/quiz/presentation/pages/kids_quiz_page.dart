import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/kids_theme.dart';
import '../../../../core/widgets/kids_card.dart';
import '../../../../core/widgets/kids_shimmer.dart';
import '../../../../core/widgets/kids_error_view.dart';
import '../../../../core/widgets/kids_badge.dart';
import '../../../../core/widgets/kids_timer_ring.dart';
import '../../../../core/widgets/kids_confetti.dart';
import '../bloc/quiz_bloc.dart';

class KidsQuizPage extends StatefulWidget {
  final int lessonId;
  
  const KidsQuizPage({
    super.key,
    required this.lessonId,
  });

  @override
  State<KidsQuizPage> createState() => _KidsQuizPageState();
}

class _KidsQuizPageState extends State<KidsQuizPage>
    with TickerProviderStateMixin {
  late AnimationController _questionController;
  late AnimationController _optionsController;
  late Animation<double> _questionAnimation;
  late Animation<double> _optionsAnimation;

  @override
  void initState() {
    super.initState();
    
    _questionController = AnimationController(
      duration: KidsTheme.regularAnimation,
      vsync: this,
    );
    
    _optionsController = AnimationController(
      duration: KidsTheme.emphaticAnimation,
      vsync: this,
    );
    
    _questionAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _questionController,
      curve: KidsTheme.fastOutSlowIn,
    ));
    
    _optionsAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _optionsController,
      curve: KidsTheme.easeInOutCubic,
    ));
    
    // Load questions when page initializes
    context.read<QuizBloc>().add(LoadQuestions(widget.lessonId));
    
    // Start animations
    _questionController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _optionsController.forward();
      }
    });
  }

  @override
  void dispose() {
    _questionController.dispose();
    _optionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [KidsTheme.primary, KidsTheme.background],
            stops: [0.0, 0.3],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<QuizBloc, QuizState>(
            builder: (context, state) {
              if (state.loading) {
                return _buildLoadingState();
              }
              
              if (state.error != null) {
                return _buildErrorState(context, state.error!);
              }
              
              if (state.completed) {
                return _buildCompletionState(context, state);
              }
              
              return _buildQuizQuestion(context, state);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Padding(
      padding: EdgeInsets.all(KidsTheme.space24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KidsShimmerBox(width: 220, height: 20),
          SizedBox(height: KidsTheme.space16),
          KidsShimmerBox(width: double.infinity, height: 160),
          SizedBox(height: KidsTheme.space16),
          KidsShimmerBox(width: 280, height: 20),
          SizedBox(height: KidsTheme.space16),
          KidsShimmerBox(width: double.infinity, height: 60),
          SizedBox(height: KidsTheme.space8),
          KidsShimmerBox(width: double.infinity, height: 60),
          SizedBox(height: KidsTheme.space8),
          KidsShimmerBox(width: double.infinity, height: 60),
          Spacer(),
          KidsShimmerBox(width: double.infinity, height: 48),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String error) {
    return KidsErrorView(
      message: error,
      emoji: '🤔',
      onRetry: () {
        context.read<QuizBloc>().add(LoadQuestions(widget.lessonId));
      },
    );
  }

  Widget _buildQuizQuestion(BuildContext context, QuizState state) {
    final question = state.questions[state.currentIndex];
    
    return Column(
      children: [
        _buildQuizHeader(context, state),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(KidsTheme.space16),
            child: Column(
              children: [
                _buildQuestionCard(context, question, state),
                const SizedBox(height: KidsTheme.space24),
                _buildOptionsList(context, question, state),
                const SizedBox(height: KidsTheme.space24),
                _buildActionButtons(context, state),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuizHeader(BuildContext context, QuizState state) {
    return Container(
      padding: const EdgeInsets.all(KidsTheme.space16),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Question ${state.currentIndex + 1} of ${state.questions.length}',
                  style: KidsTextStyles.titleMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: KidsTheme.space4),
                Text(
                  'Quiz Challenge',
                  style: KidsTextStyles.bodyMedium.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          _buildTimerRing(context, state),
        ],
      ),
    );
  }

  Widget _buildTimerRing(BuildContext context, QuizState state) {
    return KidsQuizTimer(
      timeRemaining: state.timeLeft,
      totalTime: 60, // Assuming 60 seconds per question
      onTimeUp: () {
        // Handle time up
        HapticFeedback.heavyImpact();
      },
    );
  }

  Widget _buildQuestionCard(BuildContext context, dynamic question, QuizState state) {
    return AnimatedBuilder(
      animation: _questionAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _questionAnimation.value,
          child: Opacity(
            opacity: _questionAnimation.value,
            child: KidsCard(
              backgroundColor: Colors.white,
              padding: const EdgeInsets.all(KidsTheme.space16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (question.imageUrl != null) ...[
                    _buildQuestionImage(question.imageUrl!),
                    const SizedBox(height: KidsTheme.space16),
                  ],
                  Text(
                    question.text,
                    style: KidsTextStyles.headlineSmall.copyWith(
                      color: KidsTheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (state.attemptsLeft < 3) ...[
                    const SizedBox(height: KidsTheme.space12),
                    KidsBadge(
                      text: '${state.attemptsLeft} attempts left',
                      backgroundColor: state.attemptsLeft == 1 
                          ? KidsTheme.danger 
                          : KidsTheme.secondary,
                      textColor: Colors.white,
                      icon: Icons.psychology_rounded,
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuestionImage(String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(KidsTheme.radius16),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          height: 200,
          color: KidsTheme.primary.withValues(alpha: 0.1),
          child: const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(KidsTheme.primary),
            ),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          height: 200,
          color: KidsTheme.primary.withValues(alpha: 0.1),
          child: const Icon(
            Icons.image_rounded,
            size: 48,
            color: KidsTheme.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildOptionsList(BuildContext context, dynamic question, QuizState state) {
    return AnimatedBuilder(
      animation: _optionsAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 30 * (1 - _optionsAnimation.value)),
          child: Opacity(
            opacity: _optionsAnimation.value,
            child: Column(
              children: question.choices.asMap().entries.map((entry) {
                final index = entry.key;
                final choice = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: KidsTheme.space12),
                  child: _buildOptionCard(context, choice, state, index),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptionCard(BuildContext context, dynamic choice, QuizState state, int index) {
    final isSelected = state.selectedChoiceId == choice.id;
    final showFeedback = state.feedback != null;
    final isCorrect = choice.isCorrect;
    final isWrong = isSelected && state.feedback == false;
    
    Color? cardColor;
    Color? borderColor;
    IconData? trailingIcon;
    
    if (showFeedback) {
      if (isCorrect) {
        cardColor = KidsTheme.success.withValues(alpha: 0.1);
        borderColor = KidsTheme.success;
        trailingIcon = Icons.check_circle_rounded;
      } else if (isWrong) {
        cardColor = KidsTheme.danger.withValues(alpha: 0.1);
        borderColor = KidsTheme.danger;
        trailingIcon = Icons.cancel_rounded;
      }
    } else if (isSelected) {
      cardColor = KidsTheme.primary.withValues(alpha: 0.1);
      borderColor = KidsTheme.primary;
    }
    
    return KidsConfettiBurst(
      trigger: showFeedback && isCorrect && isSelected,
      child: KidsCard(
        onTap: state.locked ? null : () {
          HapticFeedback.lightImpact();
          context.read<QuizBloc>().add(SelectChoice(choice.id));
        },
        backgroundColor: cardColor ?? Colors.white,
        padding: const EdgeInsets.all(KidsTheme.space16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected 
                    ? (borderColor ?? KidsTheme.primary)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: borderColor ?? KidsTheme.primary.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  String.fromCharCode(65 + index), // A, B, C, D
                  style: KidsTextStyles.titleMedium.copyWith(
                    color: isSelected 
                        ? Colors.white
                        : (borderColor ?? KidsTheme.primary),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: KidsTheme.space16),
            Expanded(
              child: Text(
                choice.text,
                style: KidsTextStyles.bodyLarge.copyWith(
                  color: borderColor ?? Theme.of(context).colorScheme.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
            if (trailingIcon != null) ...[
              const SizedBox(width: KidsTheme.space12),
              Icon(
                trailingIcon,
                color: borderColor,
                size: 24,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, QuizState state) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: state.locked || state.selectedChoiceId == null
                ? null
                : () {
                    HapticFeedback.mediumImpact();
                    context.read<QuizBloc>().add(const SubmitCurrent());
                  },
            icon: const Icon(Icons.check_rounded),
            label: const Text('Check Answer'),
            style: ElevatedButton.styleFrom(
              backgroundColor: KidsTheme.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: KidsTheme.space16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(KidsTheme.radius24),
              ),
            ),
          ),
        ),
        const SizedBox(width: KidsTheme.space12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: state.feedback == null
                ? null
                : () {
                    HapticFeedback.lightImpact();
                    context.read<QuizBloc>().add(const NextQuestion());
                  },
            icon: const Icon(Icons.arrow_forward_rounded),
            label: const Text('Next'),
            style: ElevatedButton.styleFrom(
              backgroundColor: KidsTheme.secondary,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: KidsTheme.space16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(KidsTheme.radius24),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCompletionState(BuildContext context, QuizState state) {
    final score = state.correctAnswers;
    final total = state.questions.length;
    final percentage = (score / total * 100).round();
    
    return KidsConfettiBurst(
      trigger: true,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(KidsTheme.space24),
          child: KidsCard(
            backgroundColor: Colors.white,
            padding: const EdgeInsets.all(KidsTheme.space32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Celebration icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: KidsTheme.sunset,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: const Icon(
                    Icons.emoji_events_rounded,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: KidsTheme.space24),
                
                // Score display
                Text(
                  'Quiz Complete!',
                  style: KidsTextStyles.displaySmall.copyWith(
                    color: KidsTheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: KidsTheme.space16),
                
                Text(
                  'You scored $score out of $total',
                  style: KidsTextStyles.titleLarge.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: KidsTheme.space8),
                
                Text(
                  '$percentage% Correct',
                  style: KidsTextStyles.headlineMedium.copyWith(
                    color: percentage >= 70 ? KidsTheme.success : KidsTheme.danger,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: KidsTheme.space24),
                
                // Performance message
                Text(
                  _getPerformanceMessage(percentage),
                  style: KidsTextStyles.bodyLarge.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: KidsTheme.space32),
                
                // Action button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      context.pop();
                    },
                    icon: const Icon(Icons.home_rounded),
                    label: const Text('Back to Lessons'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: KidsTheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: KidsTheme.space16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(KidsTheme.radius24),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getPerformanceMessage(int percentage) {
    if (percentage >= 90) {
      return 'Outstanding! You\'re a quiz master! 🌟';
    } else if (percentage >= 80) {
      return 'Excellent work! You\'re doing great! 🎉';
    } else if (percentage >= 70) {
      return 'Good job! Keep up the great work! 👍';
    } else if (percentage >= 60) {
      return 'Not bad! Practice makes perfect! 💪';
    } else {
      return 'Keep trying! Every attempt makes you better! 🚀';
    }
  }
}
