import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../providers/todo_provider.dart';
import '../providers/theme_provider.dart';
import '../models/todo_model.dart';

// Periksa apakah import ini benar
// Pastikan file add_todo_page.dart ada di folder yang sama
import 'add_todo_page.dart';
import 'todo_detail_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Initialize todos if needed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Initialize provider jika diperlukan
      context.read<TodoProvider>();
      // Anda bisa menambahkan logic inisialisasi di sini
    });
  }

  String _formatDate(DateTime d) {
    return DateFormat('dd MMM yyyy').format(d);
  }

  String _formatTime(DateTime d) {
    return DateFormat('HH:mm').format(d);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text(
          "Tugas Saya",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: false,
        actions: [
          // Profile Button
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: colorScheme.primary.withAlpha(10),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                Icons.person_rounded,
                color: colorScheme.primary,
                size: 22,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfilePage()),
                );
              },
              tooltip: "Profil",
            ),
          ),
          // Theme Toggle
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: colorScheme.primary.withAlpha(10),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                context.watch<ThemeProvider>().isDark
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded,
                color: colorScheme.primary,
                size: 22,
              ),
              onPressed: () => context.read<ThemeProvider>().toggleTheme(),
              tooltip: "Toggle Tema",
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Header Stats
          _buildStatsHeader(context),

          // Filter Chips
          _buildFilterChips(context),

          // Todo List
          Expanded(child: _buildTodoList(context)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTodoPage()),
          );
          if (mounted) setState(() {});
        },
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        icon: const Icon(Icons.add_rounded, size: 24),
        label: const Text(
          "Tugas Baru",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
    );
  }

  Widget _buildStatsHeader(BuildContext context) {
    final TodoProvider provider = context.watch<TodoProvider>();
    final List<Todo> todos = provider.todos;
    final int completedCount = todos.where((t) => t.isDone).length;
    final DateTime today = DateTime.now();
    final int todayCount = todos
        .where(
          (t) =>
              t.date != null &&
              t.date!.year == today.year &&
              t.date!.month == today.month &&
              t.date!.day == today.day,
        )
        .length;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primary.withAlpha(15),
            Theme.of(context).colorScheme.primary.withAlpha(5),
          ],
        ),
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor.withAlpha(20),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            context,
            value: todos.length.toString(),
            label: "Total Tugas",
            icon: Icons.list_alt_rounded,
            color: Colors.blue,
          ),
          _buildStatItem(
            context,
            value: completedCount.toString(),
            label: "Selesai",
            icon: Icons.check_circle_rounded,
            color: Colors.green,
          ),
          _buildStatItem(
            context,
            value: todayCount.toString(),
            label: "Hari Ini",
            icon: Icons.today_rounded,
            color: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required String value,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withAlpha(20),
            shape: BoxShape.circle,
            border: Border.all(color: color.withAlpha(40), width: 1.5),
          ),
          child: Icon(icon, size: 24, color: color),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    final TodoProvider provider = context.watch<TodoProvider>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildFilterChip(
              context,
              label: "Semua",
              isSelected: provider.filter == TodoFilter.all,
              onTap: () => provider.setFilter(TodoFilter.all),
              icon: Icons.all_inclusive_rounded,
            ),
            const SizedBox(width: 8),
            _buildFilterChip(
              context,
              label: "Hari Ini",
              isSelected: provider.filter == TodoFilter.today,
              onTap: () => provider.setFilter(TodoFilter.today),
              icon: Icons.today_rounded,
            ),
            const SizedBox(width: 8),
            _buildFilterChip(
              context,
              label: "Selesai",
              isSelected: provider.filter == TodoFilter.completed,
              onTap: () => provider.setFilter(TodoFilter.completed),
              icon: Icons.check_circle_rounded,
            ),
            const SizedBox(width: 8),
            _buildFilterChip(
              context,
              label: "Belum Selesai",
              isSelected: provider.filter == TodoFilter.pending,
              onTap: () => provider.setFilter(TodoFilter.pending),
              icon: Icons.access_time_rounded,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required IconData icon,
  }) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary.withAlpha(20)
              : colorScheme.surfaceContainerHighest.withAlpha(50),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary.withAlpha(40)
                : colorScheme.outline.withAlpha(30),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.onSurface.withAlpha(150),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.onSurface.withAlpha(180),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTodoList(BuildContext context) {
    final TodoProvider provider = context.watch<TodoProvider>();
    final List<Todo> todos = provider.filteredTodos;

    if (todos.isEmpty) {
      return _buildEmptyState(context);
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      itemCount: todos.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final Todo todo = todos[index];
        return _buildTodoCard(context, todo);
      },
    );
  }

  Widget _buildTodoCard(BuildContext context, Todo todo) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final bool isOverdue =
        !todo.isDone &&
        todo.date != null &&
        todo.date!.isBefore(DateTime.now());

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TodoDetailPage(todo: todo)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Status indicator
            if (todo.isDone)
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withAlpha(20),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.green.withAlpha(40),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 12,
                        color: Colors.green,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "Selesai",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Checkbox
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Checkbox
                      Transform.scale(
                        scale: 1.2,
                        child: Checkbox(
                          value: todo.isDone,
                          onChanged: (_) {
                            context.read<TodoProvider>().toggleStatus(todo.id!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          fillColor: WidgetStateProperty.resolveWith<Color>((
                            Set<WidgetState> states,
                          ) {
                            if (todo.isDone) {
                              return Colors.green;
                            }
                            return colorScheme.primary;
                          }),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Title
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              todo.title,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                decoration: todo.isDone
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: todo.isDone
                                    ? colorScheme.onSurface.withAlpha(120)
                                    : colorScheme.onSurface,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),

                            // Description preview
                            if (todo.description != null &&
                                todo.description!.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  todo.description!,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: colorScheme.onSurface.withAlpha(150),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Footer info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Date and Time
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_month_rounded,
                            size: 16,
                            color: colorScheme.onSurface.withAlpha(150),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _formatDate(todo.date ?? DateTime.now()),
                            style: TextStyle(
                              fontSize: 13,
                              color: colorScheme.onSurface.withAlpha(150),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.schedule_rounded,
                            size: 16,
                            color: colorScheme.onSurface.withAlpha(150),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _formatTime(todo.date ?? DateTime.now()),
                            style: TextStyle(
                              fontSize: 13,
                              color: colorScheme.onSurface.withAlpha(150),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Overdue warning
                  if (isOverdue && !todo.isDone)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Row(
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            size: 14,
                            color: Colors.red,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Tertunda",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: colorScheme.primary.withAlpha(10),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.checklist_rounded,
              size: 60,
              color: colorScheme.primary.withAlpha(100),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "Tidak ada tugas",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface.withAlpha(150),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Tambahkan tugas pertama Anda\natau ubah filter",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: colorScheme.onSurface.withAlpha(100),
            ),
          ),
        ],
      ),
    );
  }
}
