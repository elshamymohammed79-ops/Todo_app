import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_assets.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_scale.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/page_app_bar.dart';
import '../../../data/models/task.dart';
import '../../../data/stores/task_store.dart';

class EditTaskScreen extends StatefulWidget {
  const EditTaskScreen({super.key, required this.task});
  static const String routeName = '/edit-task';

  final Task task;

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  bool _saving = false;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descriptionController = TextEditingController(
      text: widget.task.description,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    final l = AppLocalizations.of(context);
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.pleaseEnterTaskTitle)),
      );
      return;
    }
    final description = _descriptionController.text.trim();
    final id = widget.task.id;
    if (id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.cantUpdateWithoutId)),
      );
      return;
    }
    setState(() => _saving = true);
    try {
      await TaskStore.instance.updateTask(
        id: id,
        title: title,
        description: description.isEmpty ? l.noDescription : description,
      );
      if (!mounted) return;
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _delete() async {
    if (_deleting) return;
    final l = AppLocalizations.of(context);
    final id = widget.task.id;
    if (id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.cantDeleteWithoutId)),
      );
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l.deleteTask),
          content: Text(l.actionCannotBeUndone),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l.delete),
            ),
          ],
        );
      },
    );
    if (confirmed != true) return;
    setState(() => _deleting = true);
    try {
      await TaskStore.instance.deleteTask(id);
      if (!mounted) return;
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => _deleting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.s20),
            child: Column(
              children: [
                PageAppBar(
                  title: l.editTask,
                  trailing: InkWell(
                    onTap: _deleting ? null : _delete,
                    borderRadius: BorderRadius.circular(AppRadii.r12),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.s10,
                        vertical: AppSpacing.s6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.danger,
                        borderRadius: BorderRadius.circular(AppRadii.r12),
                      ),
                      child: Text(
                        _deleting ? l.deleting : l.delete,
                        style: TextStyle(
                          fontSize: AppScale.sp(11),
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.s16),
                Row(
                  children: [
                    CircleAvatar(
                      radius: AppSpacing.s20,
                      backgroundImage: const AssetImage(AppAssets.flag),
                      backgroundColor: Colors.transparent,
                    ),
                    SizedBox(width: AppSpacing.s10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.inProgress, style: AppTextStyles.bodyMuted),
                          Text(
                            l.believeInYou,
                            style: AppTextStyles.bodyMuted,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.s16),
                AppTextField(
                  hint: l.group,
                  prefixAsset: AppAssets.iconHome,
                  readOnly: true,
                  suffix: Padding(
                    padding: EdgeInsets.all(AppSpacing.s12),
                    child: const Icon(Icons.expand_more),
                  ),
                ),
                SizedBox(height: AppSpacing.s12),
                AppTextField(
                  hint: l.taskName,
                  controller: _titleController,
                ),
                SizedBox(height: AppSpacing.s12),
                AppTextField(
                  hint: l.description,
                  controller: _descriptionController,
                  maxLines: 4,
                ),
                SizedBox(height: AppSpacing.s12),
                AppTextField(
                  hint: l.endTime,
                  prefixAsset: AppAssets.iconCalendar,
                  readOnly: true,
                ),
                SizedBox(height: AppSpacing.s20),
                AppPrimaryButton(
                  label: l.markAsDone,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l.notSupportedYet)),
                    );
                  },
                ),
                SizedBox(height: AppSpacing.s12),
                AppSecondaryButton(
                  label: _saving ? l.saving : l.update,
                  onPressed: _saving ? null : _save,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
