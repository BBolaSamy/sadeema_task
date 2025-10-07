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
import '../bloc/lessons_bloc.dart';

class KidsLessonsPage extends StatefulWidget {
  final int subjectId;
  
  const KidsLessonsPage({
    super.key,
    required this.subjectId,
  });

  @override
  State<KidsLessonsPage> createState() => _KidsLessonsPageState();
}

class _KidsLessonsPageState extends State<KidsLessonsPage>
    with TickerProviderStateMixin {
  late AnimationController _headerController;
  late AnimationController _listController;
  late Animation<double> _headerAnimation;
  late Animation<double> _listAnimation;
  
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    
    _headerController = AnimationController(
      duration: KidsTheme.regularAnimation,
      vsync: this,
    );
    
    _listController = AnimationController(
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
    
    _listAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _listController,
      curve: KidsTheme.easeInOutCubic,
    ));
    
    // Load lessons when page initializes
    context.read<LessonsBloc>().add(LoadLessons(widget.subjectId));
    
    // Start animations
    _headerController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _listController.forward();
      }
    });
  }

  @override
  void dispose() {
    _headerController.dispose();
    _listController.dispose();
    _searchController.dispose();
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
              _buildSearchBar(context),
              Expanded(
                child: BlocBuilder<LessonsBloc, LessonsState>(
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
                          'Lessons',
                          style: KidsTextStyles.headlineLarge.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: KidsTheme.space4),
                        Text(
                          'Choose a lesson to start learning',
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

  Widget _buildSearchBar(BuildContext context) {
    return AnimatedBuilder(
      animation: _headerAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -20 * (1 - _headerAnimation.value)),
          child: Opacity(
            opacity: _headerAnimation.value,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: KidsTheme.space16),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value.toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search lessons...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _searchQuery = '';
                            });
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(KidsTheme.radius24),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: KidsTheme.space16,
                    vertical: KidsTheme.space12,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, LessonsState state) {
    if (state.loading) {
      return _buildLoadingState();
    }

    if (state.error != null) {
      return _buildErrorState(context, state.error!);
    }

    if (state.lessons.isEmpty) {
      return _buildEmptyState(context);
    }

    return _buildLessonsList(context, state.lessons);
  }

  Widget _buildLoadingState() {
    return const Padding(
      padding: EdgeInsets.all(KidsTheme.space16),
      child: KidsShimmerList(itemCount: 8),
    );
  }

  Widget _buildErrorState(BuildContext context, String error) {
    return KidsErrorView(
      message: error,
      emoji: '📚',
      onRetry: () {
        context.read<LessonsBloc>().add(LoadLessons(widget.subjectId));
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return const KidsEmptyView.noContent(
      title: 'No lessons available',
      subtitle: 'Check back later for new lessons',
    );
  }

  Widget _buildLessonsList(BuildContext context, List<dynamic> lessons) {
    final filteredLessons = _searchQuery.isEmpty
        ? lessons
        : lessons.where((lesson) {
            final title = lesson.title.toLowerCase();
            final description = lesson.description?.toLowerCase() ?? '';
            return title.contains(_searchQuery) || description.contains(_searchQuery);
          }).toList();

    return AnimatedBuilder(
      animation: _listAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 30 * (1 - _listAnimation.value)),
          child: Opacity(
            opacity: _listAnimation.value,
            child: Column(
              children: [
                if (_searchQuery.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: KidsTheme.space16,
                      vertical: KidsTheme.space8,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.search_rounded,
                          size: 16,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: KidsTheme.space8),
                        Text(
                          '${filteredLessons.length} lesson${filteredLessons.length != 1 ? 's' : ''} found',
                          style: KidsTextStyles.bodySmall.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(KidsTheme.space16),
                    itemCount: filteredLessons.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: KidsTheme.space12),
                        child: _buildLessonCard(context, filteredLessons[index], index),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLessonCard(BuildContext context, dynamic lesson, int index) {
    final isCompleted = lesson.progress != null && lesson.progress >= 1.0;
    
    return KidsConfettiBurst(
      trigger: false, // Will be triggered on completion
      child: KidsCard(
        onTap: () {
          HapticFeedback.lightImpact();
          context.go('/quiz?lessonId=${lesson.id}');
        },
        backgroundColor: Colors.white,
        padding: const EdgeInsets.all(KidsTheme.space16),
        child: Row(
          children: [
            _buildLessonIcon(lesson, isCompleted),
            const SizedBox(width: KidsTheme.space16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLessonTitle(lesson),
                  const SizedBox(height: KidsTheme.space8),
                  if (lesson.description != null)
                    _buildLessonDescription(lesson.description!),
                  const SizedBox(height: KidsTheme.space12),
                  _buildLessonProgress(lesson),
                  const SizedBox(height: KidsTheme.space8),
                  _buildLessonBadges(lesson, isCompleted),
                ],
              ),
            ),
            _buildLessonTrailing(lesson, isCompleted),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonIcon(dynamic lesson, bool isCompleted) {
    return AnimatedContainer(
      duration: KidsTheme.microAnimation,
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: isCompleted
            ? KidsTheme.success
            : KidsTheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(KidsTheme.radius16),
        border: Border.all(
          color: isCompleted
              ? KidsTheme.success
              : KidsTheme.primary.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Icon(
        isCompleted ? Icons.check_circle_rounded : Icons.play_circle_rounded,
        color: isCompleted ? Colors.white : KidsTheme.primary,
        size: 32,
      ),
    );
  }

  Widget _buildLessonTitle(dynamic lesson) {
    return Text(
      lesson.title,
      style: KidsTextStyles.titleMedium.copyWith(
        color: KidsTheme.primary,
        fontWeight: FontWeight.bold,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildLessonDescription(String description) {
    return Text(
      description,
      style: KidsTextStyles.bodySmall.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildLessonProgress(dynamic lesson) {
    if (lesson.progress == null) return const SizedBox.shrink();
    
    final progress = lesson.progress.clamp(0.0, 1.0);
    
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

  Widget _buildLessonBadges(dynamic lesson, bool isCompleted) {
    return Wrap(
      spacing: KidsTheme.space8,
      runSpacing: KidsTheme.space4,
      children: [
        if (isCompleted)
          const KidsBadge(
            text: 'Completed',
            backgroundColor: KidsTheme.success,
            textColor: Colors.white,
            icon: Icons.check_rounded,
          ),
        if (lesson.duration != null)
          KidsBadge(
            text: '${lesson.duration} min',
            backgroundColor: KidsTheme.tertiary,
            textColor: Colors.white,
            icon: Icons.timer_rounded,
          ),
      ],
    );
  }

  Widget _buildLessonTrailing(dynamic lesson, bool isCompleted) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          isCompleted ? Icons.check_circle_rounded : Icons.arrow_forward_ios_rounded,
          color: isCompleted ? KidsTheme.success : KidsTheme.primary,
          size: 20,
        ),
        if (isCompleted) ...[
          const SizedBox(height: KidsTheme.space4),
          Text(
            'Done!',
            style: KidsTextStyles.labelSmall.copyWith(
              color: KidsTheme.success,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }
}
