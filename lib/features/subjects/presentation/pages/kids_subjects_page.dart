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
import '../../../../core/widgets/kids_confetti.dart';
import '../../domain/entities/subject.dart';
import '../bloc/subjects_bloc.dart';

class KidsSubjectsPage extends StatefulWidget {
  final int childId;
  final int termId;
  final int pathId;
  
  const KidsSubjectsPage({
    super.key,
    required this.childId,
    required this.termId,
    required this.pathId,
  });

  @override
  State<KidsSubjectsPage> createState() => _KidsSubjectsPageState();
}

class _KidsSubjectsPageState extends State<KidsSubjectsPage>
    with TickerProviderStateMixin {
  late AnimationController _headerController;
  late AnimationController _gridController;
  late Animation<double> _headerAnimation;
  late Animation<double> _gridAnimation;

  @override
  void initState() {
    super.initState();
    
    _headerController = AnimationController(
      duration: KidsTheme.regularAnimation,
      vsync: this,
    );
    
    _gridController = AnimationController(
      duration: KidsTheme.emphaticAnimation,
      vsync: this,
    );
    
    _headerAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _headerController,
      curve: KidsTheme.fastOutSlowIn,
    ));
    
    _gridAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _gridController,
      curve: KidsTheme.easeInOutCubic,
    ));
    
    // Start animations
    _headerController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _gridController.forward();
      }
    });
  }

  @override
  void dispose() {
    _headerController.dispose();
    _gridController.dispose();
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
            stops: [0.0, 0.2],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: BlocBuilder<SubjectsBloc, SubjectsState>(
                  builder: (context, state) {
                    return _buildBody(context, state);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return AnimatedBuilder(
      animation: _headerAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -30 * (1 - _headerAnimation.value)),
          child: Opacity(
            opacity: _headerAnimation.value,
            child: Container(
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
                          'Your Subjects',
                          style: KidsTextStyles.headlineLarge.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: KidsTheme.space4),
                        Text(
                          'Choose a subject to start learning',
                          style: KidsTextStyles.bodyMedium.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, SubjectsState state) {
    if (state.loading) {
      return _buildLoadingState();
    }

    if (state.error != null) {
      return _buildErrorState(context, state.error!);
    }

    if (state.subjects.isEmpty) {
      return _buildEmptyState(context);
    }

    return _buildSubjectsGrid(context, state.subjects);
  }

  Widget _buildLoadingState() {
    return const Padding(
      padding: EdgeInsets.all(KidsTheme.space16),
      child: KidsShimmerGrid(
        itemCount: 6,
        crossAxisCount: 2,
        itemHeight: 200,
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String error) {
    return KidsErrorView(
      message: error,
      emoji: '📚',
      onRetry: () {
        context.read<SubjectsBloc>().add(
          LoadSubjects(
            childId: widget.childId,
            termId: widget.termId,
            pathId: widget.pathId,
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return const KidsEmptyView.noContent(
      title: 'No subjects available',
      subtitle: 'Check back later for new subjects',
    );
  }

  Widget _buildSubjectsGrid(BuildContext context, List<Subject> subjects) {
    return AnimatedBuilder(
      animation: _gridAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 50 * (1 - _gridAnimation.value)),
          child: Opacity(
            opacity: _gridAnimation.value,
            child: Padding(
              padding: const EdgeInsets.all(KidsTheme.space16),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _getCrossAxisCount(context),
                  childAspectRatio: 0.8,
                  crossAxisSpacing: KidsTheme.space12,
                  mainAxisSpacing: KidsTheme.space12,
                ),
                itemCount: subjects.length,
                itemBuilder: (context, index) {
                  return _buildSubjectCard(context, subjects[index]);
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSubjectCard(BuildContext context, Subject subject) {
    return KidsConfettiBurst(
      trigger: false, // Will be triggered on selection
      child: KidsCard(
        onTap: () {
          HapticFeedback.lightImpact();
          context.go('/lessons?subjectId=${subject.id}');
        },
        backgroundColor: Colors.white,
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSubjectImage(subject),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(KidsTheme.space12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSubjectTitle(subject),
                    const SizedBox(height: KidsTheme.space8),
                    if (subject.description != null)
                      _buildSubjectDescription(subject.description!),
                    const SizedBox(height: KidsTheme.space12),
                    _buildSubjectProgress(subject),
                    const SizedBox(height: KidsTheme.space8),
                    _buildSubjectBadges(subject),
                    const Spacer(),
                    _buildCustomFields(subject),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectImage(Subject subject) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(KidsTheme.radius24),
          topRight: Radius.circular(KidsTheme.radius24),
        ),
        gradient: KidsTheme.indigoToSky,
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(KidsTheme.radius24),
          topRight: Radius.circular(KidsTheme.radius24),
        ),
        child: subject.imageUrl != null
            ? CachedNetworkImage(
                imageUrl: subject.imageUrl!,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 120,
                placeholder: (context, url) => Container(
                  color: KidsTheme.primary.withValues(alpha: 0.1),
                  child: const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(KidsTheme.primary),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: KidsTheme.primary.withValues(alpha: 0.1),
                  child: const Icon(
                    Icons.book_rounded,
                    size: 48,
                    color: KidsTheme.primary,
                  ),
                ),
              )
            : Container(
                color: KidsTheme.primary.withValues(alpha: 0.1),
                child: const Icon(
                  Icons.book_rounded,
                  size: 48,
                  color: KidsTheme.primary,
                ),
              ),
      ),
    );
  }

  Widget _buildSubjectTitle(Subject subject) {
    return Text(
      subject.name,
      style: KidsTextStyles.titleMedium.copyWith(
        color: KidsTheme.primary,
        fontWeight: FontWeight.bold,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildSubjectDescription(String description) {
    return Text(
      description,
      style: KidsTextStyles.bodySmall.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildSubjectProgress(Subject subject) {
    if (subject.progress == null) return const SizedBox.shrink();
    
    final progress = subject.progress!.clamp(0.0, 1.0);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progress',
              style: KidsTextStyles.labelSmall.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              '${(progress * 100).round()}%',
              style: KidsTextStyles.labelSmall.copyWith(
                color: KidsTheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: KidsTheme.space4),
        ClipRRect(
          borderRadius: BorderRadius.circular(KidsTheme.radius12),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: KidsTheme.primary.withValues(alpha: 0.1),
            valueColor: const AlwaysStoppedAnimation<Color>(KidsTheme.primary),
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectBadges(Subject subject) {
    return Wrap(
      spacing: KidsTheme.space8,
      runSpacing: KidsTheme.space4,
      children: [
        if (subject.difficulty != null)
          _buildDifficultyBadge(subject.difficulty!),
      ],
    );
  }

  Widget _buildDifficultyBadge(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return const KidsBadge.easy();
      case 'medium':
        return const KidsBadge.medium();
      case 'hard':
        return const KidsBadge.hard();
      default:
        return KidsBadge(
          text: difficulty,
          backgroundColor: KidsTheme.tertiary,
          textColor: Colors.white,
        );
    }
  }

  Widget _buildCustomFields(Subject subject) {
    if (subject.customFields.isEmpty) return const SizedBox.shrink();
    
    return Wrap(
      spacing: KidsTheme.space4,
      runSpacing: KidsTheme.space4,
      children: subject.customFields.entries.take(3).map((entry) {
        return KidsMetadataChip(
          label: entry.key,
          value: entry.value.toString(),
        );
      }).toList(),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 4;
    if (width > 800) return 3;
    if (width > 600) return 2;
    return 1;
  }
}
