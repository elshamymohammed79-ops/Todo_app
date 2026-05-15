import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_assets.dart';
import '../../../core/theme/app_scale.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/page_app_bar.dart';
import '../../../core/widgets/status_chip.dart';
import '../../../core/widgets/task_card.dart';
import '../../../data/models/task.dart';
import '../../../data/stores/task_store.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/widgets/task_shimmer.dart';
import 'edit_task_screen.dart';
import 'tasks_filter_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});
  static const String routeName = '/tasks';

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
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

  void _openFilter() {
    Navigator.pushNamed(context, TasksFilterScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.surface,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: _openFilter,
        child: const Icon(Icons.tune, color: Colors.white),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageAppBar(title: l.tasks),
              SizedBox(height: AppSpacing.s16),
              _SearchBar(),
              SizedBox(height: AppSpacing.s12),
              _ResultsRow(),
              SizedBox(height: AppSpacing.s12),
              Expanded(
                child: _loading
                    ? ListView.separated(
                        padding: EdgeInsets.zero,
                        itemCount: 5,
                        separatorBuilder: (_, __) =>
                            SizedBox(height: AppSpacing.s12),
                        itemBuilder: (_, __) => const TaskCardShimmer(),
                      )
                    : _error != null
                        ? Center(
                            child: Text(
                              _error!,
                              style: AppTextStyles.bodyMuted,
                              textAlign: TextAlign.center,
                            ),
                          )
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ValueListenableBuilder<List<Task>>(
                              valueListenable: TaskStore.instance.tasks,
                              builder: (context, tasks, _) {
                                if (tasks.isEmpty) {
                                  return ListView(
                                    physics:
                                        const AlwaysScrollableScrollPhysics(),
                                    children: const [
                                      SizedBox(height: 60),
                                      _EmptyTasksGraphic(),
                                    ],
                                  );
                                }
                                return ListView.separated(
                                  itemCount: tasks.length,
                                  separatorBuilder: (_, __) =>
                                      SizedBox(height: AppSpacing.s12),
                                  itemBuilder: (context, index) {
                                    final task = tasks[index];
                                    return TaskCard(
                                      title: task.title,
                                      subtitle: task.description,
                                      date: task.dateLabel,
                                      time: task.timeLabel,
                                      leading: ClipRRect(
                                        borderRadius: BorderRadius.circular(
                                          AppRadii.r12,
                                        ),
                                        child: Image.asset(
                                          AppAssets.flag,
                                          width: AppSpacing.s48,
                                          height: AppSpacing.s48,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      status: StatusChip(
                                        label: l.inProgress,
                                        background: AppColors.chipYellow,
                                        textColor: AppColors.textPrimary,
                                      ),
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                EditTaskScreen(task: task),
                                          ),
                                        );
                                      },
                                    ).animate().fadeIn(duration: 400.ms).slideY(
                                          begin: 0.2,
                                          end: 0,
                                          curve: Curves.easeOutQuad,
                                        );
                                  },
                                );
                              },
                            ),
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s6,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.8),
        borderRadius: BorderRadius.circular(AppRadii.r14),
        border: Border.all(color: AppColors.border.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(l.search, style: AppTextStyles.bodyMuted),
          ),
          const Icon(Icons.search, color: AppColors.textMuted),
        ],
      ),
    );
  }
}

class _ResultsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Row(
      children: [
        Text(l.results, style: AppTextStyles.bodyMuted),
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
          child: ValueListenableBuilder<List<Task>>(
            valueListenable: TaskStore.instance.tasks,
            builder: (context, tasks, _) {
              return Text(
                tasks.length.toString(),
                style: TextStyle(
                  fontSize: AppScale.sp(11),
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              );
            },
          ),
        ),
      ],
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
        children: [
          Text(
            l.noTasksYet,
            style: AppTextStyles.bodyMuted,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.s20),
          Image.asset(
            AppAssets.iconObject,
            width: AppScale.r(200),
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
