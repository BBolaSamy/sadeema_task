import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/kids_theme.dart';
import '../../../../core/widgets/kids_card.dart';
import '../../../../core/widgets/kids_shimmer.dart';
import '../../../../core/widgets/kids_error_view.dart';
import '../../../../core/widgets/kids_confetti.dart';
import '../bloc/hierarchy_bloc.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../domain/entities/hierarchy.dart';

class KidsHomePage extends StatefulWidget {
  const KidsHomePage({super.key});

  @override
  State<KidsHomePage> createState() => _KidsHomePageState();
}

class _KidsHomePageState extends State<KidsHomePage>
    with TickerProviderStateMixin {
  late AnimationController _stepperController;
  late AnimationController _cardsController;
  late Animation<double> _stepperAnimation;
  late Animation<double> _cardsAnimation;

  @override
  void initState() {
    super.initState();
    
    _stepperController = AnimationController(
      duration: KidsTheme.regularAnimation,
      vsync: this,
    );
    
    _cardsController = AnimationController(
      duration: KidsTheme.emphaticAnimation,
      vsync: this,
    );
    
    _stepperAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _stepperController,
      curve: KidsTheme.fastOutSlowIn,
    ));
    
    _cardsAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _cardsController,
      curve: KidsTheme.easeInOutCubic,
    ));
    
    // Load systems when page initializes
    context.read<HierarchyBloc>().add(const LoadSystems());
    
    // Start animations
    _stepperController.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        _cardsController.forward();
      }
    });
  }

  @override
  void dispose() {
    _stepperController.dispose();
    _cardsController.dispose();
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
          child: Column(
            children: [
              _buildAppBar(context),
              Expanded(
                child: BlocBuilder<HierarchyBloc, HierarchyState>(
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

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(KidsTheme.space16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Learning Journey',
                  style: KidsTextStyles.headlineLarge.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: KidsTheme.space4),
                Text(
                  'Choose your educational path',
                  style: KidsTextStyles.bodyMedium.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _showLogoutDialog(context),
            icon: const Icon(
              Icons.logout_rounded,
              color: Colors.white,
            ),
            tooltip: 'Logout',
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, HierarchyState state) {
    if (state.loading) {
      return _buildLoadingState();
    }

    if (state.error != null) {
      return _buildErrorState(context, state.error!);
    }

    return _buildHierarchyNavigation(context, state);
  }

  Widget _buildLoadingState() {
    return const Padding(
      padding: EdgeInsets.all(KidsTheme.space24),
      child: Column(
        children: [
          KidsShimmerBox(width: double.infinity, height: 60),
          SizedBox(height: KidsTheme.space16),
          KidsShimmerGrid(itemCount: 6, crossAxisCount: 2),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String error) {
    return KidsErrorView(
      message: error,
      emoji: '😅',
      onRetry: () {
        context.read<HierarchyBloc>().add(const LoadSystems());
      },
    );
  }

  Widget _buildHierarchyNavigation(BuildContext context, HierarchyState state) {
    return Column(
      children: [
        _buildJourneyStepper(context, state),
        Expanded(
          child: _buildCurrentStep(context, state),
        ),
      ],
    );
  }

  Widget _buildJourneyStepper(BuildContext context, HierarchyState state) {
    final steps = [
      _JourneyStep(
        title: 'System',
        icon: Icons.school_rounded,
        isActive: state.selectedSystem == null,
        isCompleted: state.selectedSystem != null,
      ),
      _JourneyStep(
        title: 'Stage',
        icon: Icons.timeline_rounded,
        isActive: state.selectedSystem != null && state.selectedStage == null,
        isCompleted: state.selectedStage != null,
      ),
      _JourneyStep(
        title: 'Classroom',
        icon: Icons.class_rounded,
        isActive: state.selectedStage != null && state.selectedClassroom == null,
        isCompleted: state.selectedClassroom != null,
      ),
      _JourneyStep(
        title: 'Term',
        icon: Icons.calendar_today_rounded,
        isActive: state.selectedClassroom != null && state.selectedTerm == null,
        isCompleted: state.selectedTerm != null,
      ),
      _JourneyStep(
        title: 'Path',
        icon: Icons.track_changes_rounded,
        isActive: state.selectedTerm != null && state.selectedPath == null && state.paths.isNotEmpty,
        isCompleted: state.selectedPath != null,
      ),
    ];

    return AnimatedBuilder(
      animation: _stepperAnimation,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.all(KidsTheme.space16),
          padding: const EdgeInsets.all(KidsTheme.space16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(KidsTheme.radius24),
            boxShadow: KidsTheme.softShadow,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: steps.map((step) {
              final index = steps.indexOf(step);
              return Expanded(
                child: AnimatedContainer(
                  duration: KidsTheme.microAnimation,
                  curve: KidsTheme.easeInOutCubic,
                  child: _buildStepItem(context, step, index),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildStepItem(BuildContext context, _JourneyStep step, int index) {
    final canNavigateBack = step.isCompleted || step.isActive;
    
    return GestureDetector(
      onTap: canNavigateBack ? () => _handleStepTap(context, index) : null,
      child: MouseRegion(
        cursor: canNavigateBack ? SystemMouseCursors.click : SystemMouseCursors.basic,
        child: Column(
          children: [
            AnimatedContainer(
              duration: KidsTheme.microAnimation,
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: step.isCompleted
                    ? KidsTheme.success
                    : step.isActive
                        ? KidsTheme.primary
                        : KidsTheme.background,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: step.isActive ? KidsTheme.primary : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Icon(
                step.icon,
                color: step.isCompleted || step.isActive
                    ? Colors.white
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ),
            const SizedBox(height: KidsTheme.space8),
            Text(
              step.title,
              style: KidsTextStyles.labelSmall.copyWith(
                color: step.isActive
                    ? KidsTheme.primary
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                fontWeight: step.isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentStep(BuildContext context, HierarchyState state) {
    if (state.selectedSystem == null) {
      return _buildSystemsStep(context, state);
    }
    if (state.selectedStage == null) {
      return _buildStagesStep(context, state);
    }
    if (state.selectedClassroom == null) {
      return _buildClassroomsStep(context, state);
    }
    if (state.selectedTerm == null) {
      return _buildTermsStep(context, state);
    }
    if (state.selectedPath == null && state.paths.isNotEmpty) {
      return _buildPathsStep(context, state);
    }
    
    // All steps completed, navigate to subjects
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToSubjects(context, state);
    });
    
    return _buildCompletionState(context);
  }

  Widget _buildSystemsStep(BuildContext context, HierarchyState state) {
    return _buildStepContent(
      context: context,
      title: 'Choose Your Education System',
      subtitle: 'Select the educational system you follow',
      icon: Icons.school_rounded,
      items: state.systems,
      onItemTap: (index) {
        HapticFeedback.lightImpact();
        context.read<HierarchyBloc>().add(SystemSelected(state.systems[index]));
      },
    );
  }

  Widget _buildStagesStep(BuildContext context, HierarchyState state) {
    final stagesToShow = state.selectedSystem?.stages.isNotEmpty == true 
        ? state.selectedSystem!.stages 
        : state.stages;
    
    return _buildStepContent(
      context: context,
      title: 'Select Your Educational Stage',
      subtitle: 'Choose your current educational level',
      icon: Icons.timeline_rounded,
      items: stagesToShow,
      onItemTap: (index) {
        HapticFeedback.lightImpact();
        context.read<HierarchyBloc>().add(StageSelected(stagesToShow[index]));
      },
    );
  }

  Widget _buildClassroomsStep(BuildContext context, HierarchyState state) {
    return _buildStepContent(
      context: context,
      title: 'Pick Your Classroom',
      subtitle: 'Select your grade or classroom',
      icon: Icons.class_rounded,
      items: state.classrooms,
      onItemTap: (index) {
        HapticFeedback.lightImpact();
        context.read<HierarchyBloc>().add(ClassroomSelected(state.classrooms[index]));
      },
    );
  }

  Widget _buildTermsStep(BuildContext context, HierarchyState state) {
    return _buildStepContent(
      context: context,
      title: 'Choose Academic Term',
      subtitle: 'Select the term you want to study',
      icon: Icons.calendar_today_rounded,
      items: state.terms,
      onItemTap: (index) {
        HapticFeedback.lightImpact();
        context.read<HierarchyBloc>().add(TermSelected(state.terms[index]));
      },
    );
  }

  Widget _buildPathsStep(BuildContext context, HierarchyState state) {
    return _buildStepContent(
      context: context,
      title: 'Select Educational Track',
      subtitle: 'Choose your specialized track (Secondary Education)',
      icon: Icons.track_changes_rounded,
      items: state.paths,
      onItemTap: (index) {
        HapticFeedback.lightImpact();
        context.read<HierarchyBloc>().add(PathSelected(state.paths[index]));
      },
    );
  }

  Widget _buildStepContent({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required List<dynamic> items,
    required Function(int) onItemTap,
  }) {
    return AnimatedBuilder(
      animation: _cardsAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 30 * (1 - _cardsAnimation.value)),
          child: Opacity(
            opacity: _cardsAnimation.value,
            child: Padding(
              padding: const EdgeInsets.all(KidsTheme.space16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStepHeader(context, title, subtitle, icon),
                  const SizedBox(height: KidsTheme.space24),
                  Expanded(
                    child: _buildItemsGrid(context, items, onItemTap),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepHeader(BuildContext context, String title, String subtitle, IconData icon) {
    return KidsCard(
      backgroundColor: Colors.white,
      padding: const EdgeInsets.all(KidsTheme.space16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(KidsTheme.space12),
            decoration: BoxDecoration(
              gradient: KidsTheme.indigoToSky,
              borderRadius: BorderRadius.circular(KidsTheme.radius16),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: KidsTheme.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: KidsTextStyles.headlineSmall.copyWith(
                    color: KidsTheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: KidsTheme.space4),
                Text(
                  subtitle,
                  style: KidsTextStyles.bodyMedium.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemsGrid(BuildContext context, List<dynamic> items, Function(int) onItemTap) {
    if (items.isEmpty) {
      return const KidsEmptyView.noContent(
        title: 'No options available',
        subtitle: 'Please try again later',
      );
    }

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _getCrossAxisCount(context),
        childAspectRatio: 1.2,
        crossAxisSpacing: KidsTheme.space12,
        mainAxisSpacing: KidsTheme.space12,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _buildItemCard(context, items[index], index, onItemTap);
      },
    );
  }

  Widget _buildItemCard(BuildContext context, dynamic item, int index, Function(int) onItemTap) {
    final name = _getItemName(item);
    final icon = _getItemIcon(item);
    
    return KidsConfettiBurst(
      trigger: false, // Will be triggered on selection
      child: AnimatedContainer(
        duration: KidsTheme.microAnimation,
        curve: KidsTheme.easeInOutCubic,
        child: KidsCard(
          onTap: () => onItemTap(index),
          backgroundColor: Colors.white,
          padding: const EdgeInsets.all(KidsTheme.space16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(KidsTheme.space12),
                decoration: BoxDecoration(
                  color: KidsTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(KidsTheme.radius16),
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: KidsTheme.primary,
                ),
              ),
              const SizedBox(height: KidsTheme.space12),
              Text(
                name,
                style: KidsTextStyles.titleMedium.copyWith(
                  color: KidsTheme.primary,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompletionState(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(KidsTheme.primary),
          ),
          SizedBox(height: KidsTheme.space16),
          Text(
            'Preparing your subjects...',
            style: KidsTextStyles.bodyLarge,
          ),
        ],
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 4;
    if (width > 800) return 3;
    if (width > 600) return 2;
    return 1;
  }

  String _getItemName(dynamic item) {
    if (item is System) return item.name;
    if (item is Stage) return item.name;
    if (item is Classroom) return item.name;
    if (item is Term) return item.name;
    if (item is PathTrack) return item.name;
    return item.toString();
  }

  IconData _getItemIcon(dynamic item) {
    if (item is System) return Icons.school_rounded;
    if (item is Stage) return Icons.timeline_rounded;
    if (item is Classroom) return Icons.class_rounded;
    if (item is Term) return Icons.calendar_today_rounded;
    if (item is PathTrack) return Icons.track_changes_rounded;
    return Icons.help_outline_rounded;
  }

  void _handleStepTap(BuildContext context, int stepIndex) {
    final bloc = context.read<HierarchyBloc>();
    
    HapticFeedback.lightImpact();
    
    switch (stepIndex) {
      case 0: // System step
        // Go back to systems selection - clear all subsequent selections
        bloc.add(const GoBackToSystems());
        break;
      case 1: // Stage step
        // Go back to stages selection - clear classroom, term, and path selections
        bloc.add(const GoBackToStages());
        break;
      case 2: // Classroom step
        // Go back to classrooms selection - clear term and path selections
        bloc.add(const GoBackToClassrooms());
        break;
      case 3: // Term step
        // Go back to terms selection - clear path selection
        bloc.add(const GoBackToTerms());
        break;
      case 4: // Path step
        // Go back to paths selection - no need to clear anything
        bloc.add(const GoBackToPaths());
        break;
    }
  }

  void _navigateToSubjects(BuildContext context, HierarchyState state) {
    if (context.mounted && state.selectedTerm != null) {
      final pathId = state.selectedPath?.id ?? 0;
      final authState = context.read<AuthBloc>().state;
      final childId = authState is AuthAuthenticated ? authState.user.id : 1;
      context.go('/subjects?childId=$childId&termId=${state.selectedTerm!.id}&pathId=$pathId');
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KidsTheme.radius24),
        ),
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<AuthBloc>().add(const AuthLogout());
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class _JourneyStep {
  final String title;
  final IconData icon;
  final bool isActive;
  final bool isCompleted;

  _JourneyStep({
    required this.title,
    required this.icon,
    required this.isActive,
    required this.isCompleted,
  });
}
