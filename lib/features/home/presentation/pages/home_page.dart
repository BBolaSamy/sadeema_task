import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/hierarchy_bloc.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../domain/entities/hierarchy.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Load systems when page initializes
    context.read<HierarchyBloc>().add(const LoadSystems());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: BlocBuilder<HierarchyBloc, HierarchyState>(
        builder: (context, state) {
          return _buildBody(context, state);
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Educational Hierarchy'),
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.logout),
          tooltip: 'Logout',
          onPressed: () {
            _showLogoutDialog(context);
          },
        ),
      ],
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
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading educational systems...'),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Error Loading Data',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                context.read<HierarchyBloc>().add(const LoadSystems());
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHierarchyNavigation(BuildContext context, HierarchyState state) {
    return Column(
      children: [
        _buildBreadcrumb(context, state),
        Expanded(
          child: _buildCurrentStep(context, state),
        ),
      ],
    );
  }

  Widget _buildBreadcrumb(BuildContext context, HierarchyState state) {
    final steps = <String>[];
    
    if (state.selectedSystem != null) {
      steps.add(state.selectedSystem!.name);
    }
    if (state.selectedStage != null) {
      steps.add(state.selectedStage!.name);
    }
    if (state.selectedClassroom != null) {
      steps.add(state.selectedClassroom!.name);
    }
    if (state.selectedTerm != null) {
      steps.add(state.selectedTerm!.name);
    }
    if (state.selectedPath != null) {
      steps.add(state.selectedPath!.name);
    }

    if (steps.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.school,
            size: 20,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: steps.asMap().entries.map((entry) {
                  final index = entry.key;
                  final step = entry.value;
                  return Row(
                    children: [
                      if (index > 0) ...[
                        Icon(
                          Icons.chevron_right,
                          size: 16,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 8),
                      ],
                      GestureDetector(
                        onTap: () => _handleBreadcrumbTap(context, index),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            step,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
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
    return _HierarchyStep(
      title: '1. Education System Selection',
      subtitle: 'Choose your educational system',
      icon: Icons.school,
      items: state.systems,
      onItemTap: (index) {
        context.read<HierarchyBloc>().add(SystemSelected(state.systems[index]));
      },
    );
  }

  Widget _buildStagesStep(BuildContext context, HierarchyState state) {
    final stagesToShow = state.selectedSystem?.stages.isNotEmpty == true 
        ? state.selectedSystem!.stages 
        : state.stages;
    
    return _HierarchyStep(
      title: '2. Educational Stage Selection',
      subtitle: 'Select your educational stage',
      icon: Icons.timeline,
      items: stagesToShow,
      onItemTap: (index) {
        context.read<HierarchyBloc>().add(StageSelected(stagesToShow[index]));
      },
    );
  }

  Widget _buildClassroomsStep(BuildContext context, HierarchyState state) {
    return _HierarchyStep(
      title: '3. Classroom/Grade Selection',
      subtitle: 'Choose your classroom or grade level',
      icon: Icons.class_,
      items: state.classrooms,
      onItemTap: (index) {
        context.read<HierarchyBloc>().add(ClassroomSelected(state.classrooms[index]));
      },
    );
  }

  Widget _buildTermsStep(BuildContext context, HierarchyState state) {
    return _HierarchyStep(
      title: '4. Academic Term Selection',
      subtitle: 'Select the academic term',
      icon: Icons.calendar_today,
      items: state.terms,
      onItemTap: (index) {
        context.read<HierarchyBloc>().add(TermSelected(state.terms[index]));
      },
    );
  }

  Widget _buildPathsStep(BuildContext context, HierarchyState state) {
    return _HierarchyStep(
      title: '5. Educational Track Selection',
      subtitle: 'Choose your educational track (Secondary Education)',
      icon: Icons.track_changes,
      items: state.paths,
      onItemTap: (index) {
        context.read<HierarchyBloc>().add(PathSelected(state.paths[index]));
      },
    );
  }

  Widget _buildCompletionState(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Preparing your subjects...'),
        ],
      ),
    );
  }

  void _handleBreadcrumbTap(BuildContext context, int index) {
    final bloc = context.read<HierarchyBloc>();
    
    // Reset selections based on breadcrumb tap
    if (index == 0) {
      // Go back to systems
      bloc.add(const LoadSystems());
    } else if (index == 1) {
      // Go back to stages
      final state = bloc.state;
      if (state.selectedSystem != null) {
        bloc.add(SystemSelected(state.selectedSystem!));
      }
    } else if (index == 2) {
      // Go back to classrooms
      final state = bloc.state;
      if (state.selectedStage != null) {
        bloc.add(StageSelected(state.selectedStage!));
      }
    } else if (index == 3) {
      // Go back to terms
      final state = bloc.state;
      if (state.selectedClassroom != null) {
        bloc.add(ClassroomSelected(state.selectedClassroom!));
      }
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
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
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

class _HierarchyStep extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<dynamic> items;
  final Function(int index) onItemTap;

  const _HierarchyStep({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.items,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const SizedBox(height: 24),
          Expanded(
            child: _buildItemsGrid(context),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primaryContainer,
            Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.onPrimary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimaryContainer.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemsGrid(BuildContext context) {
    if (items.isEmpty) {
      return _buildEmptyState(context);
    }

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _getCrossAxisCount(context),
        childAspectRatio: 2.5,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => _buildItemCard(context, index),
    );
  }

  Widget _buildItemCard(BuildContext context, int index) {
    final item = items[index];
    final name = _getItemName(item);
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => onItemTap(index),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getItemIcon(item),
                size: 32,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                name,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'No items available',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please try again later',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
            ),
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
    if (item is System) return Icons.school;
    if (item is Stage) return Icons.timeline;
    if (item is Classroom) return Icons.class_;
    if (item is Term) return Icons.calendar_today;
    if (item is PathTrack) return Icons.track_changes;
    return Icons.help_outline;
  }
}


