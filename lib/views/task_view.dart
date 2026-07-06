import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/task_controller.dart';
import '../utils/app_constants.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/primary_button.dart';

class TaskView extends StatefulWidget {
  const TaskView({super.key});

  @override
  State<TaskView> createState() => _TaskViewState();
}

class _TaskViewState extends State<TaskView> {
  static const int _activeNavIndex = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TaskController>(context, listen: false).fetchTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TaskController>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.topCenter,
                    radius: 1.2,
                    colors: [
                      AppColors.primaryContainer.withValues(alpha: 0.05),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.marginMobile,
                vertical:   AppSpacing.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context, controller),
                  const SizedBox(height: AppSpacing.md),
                  _buildAPIStatusIndicator(controller),
                  const SizedBox(height: AppSpacing.sm),
                  Expanded(
                    child: controller.isLoading
                        ? Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.primaryContainer,
                              ),
                            ),
                          )
                        : _buildTaskList(controller),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 72),
        child: FloatingActionButton(
          onPressed: () => _showAddTaskBottomSheet(context, controller),
          backgroundColor: AppColors.primaryContainer,
          elevation: 4,
          shape: const CircleBorder(),
          child: const Icon(Icons.add_rounded, color: Colors.white),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _activeNavIndex,
        onTap: (index) {
          if (index == 3) {
            return;
          }
          if (index == 2) {
            Navigator.pushNamed(context, '/mood');
            return;
          }
          if (index != _activeNavIndex) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/home',
              (route) => false,
            );
          }
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, TaskController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShaderMask(
              shaderCallback: (bounds) =>
                  AppColors.primaryGradient.createShader(bounds),
              child: const Text(
                'My Tasks',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.base),
            Text(
              '${controller.tasks.where((t) => !t.isCompleted).length} pending tasks',
              style: AppTypography.caption,
            ),
          ],
        ),
        GestureDetector(
          onTap: () => controller.fetchTasks(),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.xs),
            decoration: AppColors.glassCard(
              borderRadius: AppSpacing.borderRadiusMd,
            ),
            child: Icon(
              Icons.refresh_rounded,
              color: AppColors.secondary,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAPIStatusIndicator(TaskController controller) {
    if (controller.errorMessage == null) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.errorContainer.withValues(alpha: 0.15),
        border: Border.all(
          color: AppColors.error.withValues(alpha: 0.3),
        ),
        borderRadius: AppSpacing.borderRadiusMd,
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: AppColors.error,
            size: 18,
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              controller.errorMessage!,
              style: AppTypography.caption.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskList(TaskController controller) {
    final tasks = controller.tasks;

    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.assignment_turned_in_outlined,
              size: 64,
              color: AppColors.outline.withValues(alpha: 0.4),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text('All caught up!', style: AppTypography.subheading),
            const SizedBox(height: AppSpacing.base),
            Text(
              'Add tasks below or click refresh to fetch.',
              style: AppTypography.body,
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      itemCount: tasks.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final task = tasks[index];

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer.withValues(alpha: 0.6),
            borderRadius: AppSpacing.borderRadiusLg,
            border: Border.all(
              color: task.isCompleted
                  ? AppColors.success.withValues(alpha: 0.3)
                  : AppColors.outlineVariant,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => controller.toggleTaskCompletion(task.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: task.isCompleted
                        ? AppColors.success
                        : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: task.isCompleted
                          ? AppColors.success
                          : AppColors.outline,
                      width: 2,
                    ),
                  ),
                  child: task.isCompleted
                      ? const Icon(
                          Icons.check_rounded,
                          size: 14,
                          color: Colors.white,
                        )
                      : null,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: AppTypography.subheading.copyWith(
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        color: task.isCompleted
                            ? AppColors.outline
                            : AppColors.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (task.description.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.base),
                      Text(
                        task.description,
                        style: AppTypography.body.copyWith(
                          decoration: task.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                          color: task.isCompleted
                              ? AppColors.outline.withValues(alpha: 0.7)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => controller.deleteTask(task.id),
                child: Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.error,
                  size: 20,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddTaskBottomSheet(BuildContext context, TaskController controller) {
    final titleCtrl = TextEditingController();
    final descCtrl  = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: EdgeInsets.only(
            top:    AppSpacing.md,
            left:   AppSpacing.md,
            right:  AppSpacing.md,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHigh,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(
              top: BorderSide(
                color: AppColors.outlineVariant,
                width: 1,
              ),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 48,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.outlineVariant,
                    borderRadius: AppSpacing.borderRadiusFull,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text('Add New Task', style: AppTypography.headlineMd),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: titleCtrl,
                autofocus: true,
                style: AppTypography.bodyMd
                    .copyWith(color: AppColors.onSurface),
                decoration: _inputDecoration('Task Title'),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: descCtrl,
                maxLines: 2,
                style: AppTypography.bodyMd
                    .copyWith(color: AppColors.onSurface),
                decoration: _inputDecoration('Description (Optional)'),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: 'Save Task',
                gradient: AppColors.primaryGradient,
                textColor: Colors.white,
                height: 48,
                onTap: () {
                  if (titleCtrl.text.trim().isNotEmpty) {
                    controller.addTask(
                      titleCtrl.text,
                      descCtrl.text,
                    );
                    Navigator.pop(ctx);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: AppColors.outline),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.outlineVariant),
        borderRadius: AppSpacing.borderRadiusMd,
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.primaryContainer),
        borderRadius: AppSpacing.borderRadiusMd,
      ),
    );
  }
}
