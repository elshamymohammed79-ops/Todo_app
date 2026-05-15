import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_assets.dart';
import '../../../core/theme/app_scale.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/task_card.dart';
import '../../../core/widgets/user_app_bar.dart';
import '../../../data/models/task.dart';
import '../../../data/stores/task_store.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/widgets/task_shimmer.dart';
import '../../profile/screens/profile_screen.dart';
import '../../tasks/screens/add_task_screen.dart';
import '../../tasks/screens/edit_task_screen.dart';
import '../../tasks/screens/tasks_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await TaskStore.instance.refresh();
    } catch (error) {
      _error = error.toString();
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  void _openAddTask() {
    Navigator.pushNamed(context, AddTaskScreen.routeName);
  }

  void _openTasks() {
    Navigator.pushNamed(context, TasksScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: _openAddTask,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UserAppBar(
                trailing: _AddIcon(onTap: _openAddTask),
                onAvatarTap: () {
                  Navigator.pushNamed(context, ProfileScreen.routeName);
                },
              ),
              SizedBox(height: AppSpacing.s16),
              Expanded(child: _buildContent()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final l = AppLocalizations.of(context);
    if (_loading) {
      return ListView.separated(
        padding: EdgeInsets.zero,
        itemCount: 5,
        separatorBuilder: (_, __) => SizedBox(height: AppSpacing.s12),
        itemBuilder: (_, __) => const TaskCardShimmer(),
      );
    }
    if (_error != null) {
      return _ErrorState(message: _error!, onRetry: _load);
    }
    return ValueListenableBuilder<List<Task>>(
      valueListenable: TaskStore.instance.tasks,
      builder: (context, tasks, _) {
        if (tasks.isEmpty) {
          return const _EmptyTasksGraphic();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SummaryCard(
              totalTasks: tasks.length,
              onViewTasks: _openTasks,
            ),
            SizedBox(height: AppSpacing.s16),
            Row(
              children: [
                Text(l.tasks, style: AppTextStyles.titleSm),
                SizedBox(width: AppSpacing.s8),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.s8,
                    vertical: AppSpacing.s4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.chipGreen,
                    borderRadius: BorderRadius.circular(AppRadii.r10),
                  ),
                  child: Text(
                    tasks.length.toString(),
                    style: TextStyle(
                      fontSize: AppScale.sp(11),
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.s16),
            Expanded(
              child: ListView.separated(
                itemCount: tasks.length,
                separatorBuilder: (_, __) => SizedBox(height: AppSpacing.s12),
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return TaskCard(
                    title: task.title,
                    subtitle: task.description,
                    date: task.dateLabel,
                    time: task.timeLabel,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditTaskScreen(task: task),
                        ),
                      );
                    },
                  ).animate().fadeIn(duration: 400.ms).slideY(
                        begin: 0.2,
                        end: 0,
                        curve: Curves.easeOutQuad,
                      );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _EmptyTasksGraphic extends StatelessWidget {
  const _EmptyTasksGraphic();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            l.noTasksYet,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMuted,
          ),
          SizedBox(height: AppSpacing.s24),
          Image.asset(
            AppAssets.iconObject,
            width: AppScale.r(220),
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final int totalTasks;
  final VoidCallback onViewTasks;

  const _SummaryCard({
    required this.totalTasks,
    required this.onViewTasks,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppRadii.r16),
        boxShadow: AppShadows.soft,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.todayTasksAlmostDone,
                  style: TextStyle(
                    fontSize: AppScale.sp(12),
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: AppSpacing.s8),
                Text(
                  "80%",
                  style: TextStyle(
                    fontSize: AppScale.sp(24),
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ).animate().fadeIn(delay: 200.ms).scale(begin: const Offset(0.5, 0.5)),
                SizedBox(height: AppSpacing.s8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadii.r10),
                  child: LinearProgressIndicator(
                    value: 0.8,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    valueColor: const AlwaysStoppedAnimation(Colors.white),
                    minHeight: AppSpacing.s6,
                  ),
                ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.5, end: 0),
              ],
            ),
          ),
          TextButton(
            onPressed: onViewTasks,
            style: TextButton.styleFrom(
              backgroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.s14,
                vertical: AppSpacing.s8,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.r12),
              ),
            ),
            child: Text(
              l.viewTasks,
              style: TextStyle(
                fontSize: AppScale.sp(12),
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddIcon extends StatelessWidget {
  final VoidCallback onTap;

  const _AddIcon({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.r10),
      child: Container(
        width: AppSpacing.s32,
        height: AppSpacing.s32,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.r10),
          boxShadow: AppShadows.soft,
        ),
        child: Icon(
          Icons.add,
          size: AppScale.r(18),
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l.couldntLoadTasks,
              style: AppTextStyles.titleSm,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.s8),
            Text(
              message,
              style: AppTextStyles.bodyMuted,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.s16),
            AppPrimaryButton(label: l.retry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
