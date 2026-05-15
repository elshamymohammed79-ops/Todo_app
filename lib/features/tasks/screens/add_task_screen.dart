import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_assets.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/stores/task_store.dart';
import '../../../core/widgets/app_asset_icon.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/page_app_bar.dart';
import '../../home/screens/home_screen.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});
  static const String routeName = '/add-task';

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  bool showDropdown = false;
  bool _submitting = false;
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController groupController = TextEditingController(
    text: "Home",
  );
  final TextEditingController timeController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    groupController.dispose();
    timeController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];
    return "${date.day} ${months[date.month - 1]}, ${date.year}";
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final suffix = time.hour >= 12 ? "pm" : "am";
    return "$hour:$minute $suffix";
  }

  Future<void> _pickDateTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (date == null) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time == null) return;
    timeController.text = "${_formatDate(date)}   ${_formatTime(time)}";
  }

  Future<void> _addTask() async {
    final l = AppLocalizations.of(context);
    final title = titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.pleaseEnterTaskTitle)));
      return;
    }

    final description = descriptionController.text.trim();
    if (_submitting) return;
    setState(() => _submitting = true);
    try {
      await TaskStore.instance.addTask(
        title: title,
        description: description.isEmpty ? l.noDescription : description,
      );
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        HomeScreen.routeName,
        (route) => false,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    // Update group controller text based on locale
    if (groupController.text == "Home" || groupController.text == "المنزل") {
      groupController.text = l.home;
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.s20),
            child: Column(
              children: [
                PageAppBar(title: l.addTask),
                SizedBox(height: AppSpacing.s16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadii.r16),
                  child: Image.asset(
                    AppAssets.flag,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ).animate().fadeIn().scale(),
                SizedBox(height: AppSpacing.s16),
                AppTextField(hint: l.title, controller: titleController)
                    .animate()
                    .fadeIn(delay: 200.ms)
                    .slideY(begin: 0.2, end: 0),
                SizedBox(height: AppSpacing.s12),
                AppTextField(
                  hint: l.description,
                  controller: descriptionController,
                  maxLines: 3,
                ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),
                SizedBox(height: AppSpacing.s12),
                AppTextField(
                  hint: l.group,
                  prefixAsset: AppAssets.iconHome,
                  controller: groupController,
                  readOnly: true,
                  onTap: () {
                    setState(() => showDropdown = !showDropdown);
                  },
                  suffix: Padding(
                    padding: EdgeInsets.all(AppSpacing.s12),
                    child: Icon(Icons.expand_more),
                  ),
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),
                if (showDropdown) ...[
                  SizedBox(height: AppSpacing.s8),
                  Container(
                    padding: EdgeInsets.all(AppSpacing.s12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadii.r14),
                      boxShadow: AppShadows.soft,
                    ),
                    child: Column(
                      children: [
                        _GroupOption(
                          label: l.home,
                          icon: AppAssets.iconHome,
                          fallback: Icons.home,
                          onTap: () {
                            groupController.text = l.home;
                            setState(() => showDropdown = false);
                          },
                        ),
                        SizedBox(height: AppSpacing.s8),
                        _GroupOption(
                          label: l.personal,
                          icon: AppAssets.iconProfile,
                          fallback: Icons.person,
                          onTap: () {
                            groupController.text = l.personal;
                            setState(() => showDropdown = false);
                          },
                        ),
                        SizedBox(height: AppSpacing.s8),
                        _GroupOption(
                          label: l.work,
                          icon: AppAssets.iconPassword,
                          fallback: Icons.work,
                          onTap: () {
                            groupController.text = l.work;
                            setState(() => showDropdown = false);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
                SizedBox(height: AppSpacing.s12),
                AppTextField(
                  hint: l.endTime,
                  prefixAsset: AppAssets.iconCalendar,
                  controller: timeController,
                  readOnly: true,
                  onTap: _pickDateTime,
                ),
                SizedBox(height: AppSpacing.s20),
                AppPrimaryButton(
                  label: _submitting ? l.saving : l.addTask,
                  onPressed: _submitting ? null : _addTask,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GroupOption extends StatelessWidget {
  final String label;
  final String icon;
  final IconData fallback;
  final VoidCallback? onTap;

  const _GroupOption({
    required this.label,
    required this.icon,
    required this.fallback,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.r10),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.s6),
        child: Row(
          children: [
            AppAssetIcon(asset: icon, fallback: fallback, size: 18),
            SizedBox(width: AppSpacing.s10),
            Text(label, style: AppTextStyles.body),
          ],
        ),
      ),
    );
  }
}
