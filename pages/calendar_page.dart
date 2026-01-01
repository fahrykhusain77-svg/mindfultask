import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../providers/user_provider.dart';
import '../models/todo_model.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final Map<DateTime, List<Todo>> _events = {};

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadEvents();
    });
  }

  Future<void> _loadEvents() async {
    if (!mounted) return;

    final todoProvider = context.read<TodoProvider>();

    _events.clear();

    for (var todo in todoProvider.todos) {
      if (todo.date != null) {
        final dateKey = DateTime(
          todo.date!.year,
          todo.date!.month,
          todo.date!.day,
        );
        _events.putIfAbsent(dateKey, () => []).add(todo);
      }

      if (todo.createdAt != null) {
        final createdAtKey = DateTime(
          todo.createdAt!.year,
          todo.createdAt!.month,
          todo.createdAt!.day,
        );

        if (!_events.containsKey(createdAtKey) ||
            !_events[createdAtKey]!.contains(todo)) {
          _events.putIfAbsent(createdAtKey, () => []).add(todo);
        }
      }
    }

    if (mounted) {
      setState(() {});
    }
  }

  List<Todo> _getEventsForDay(DateTime day) {
    final dateKey = DateTime(day.year, day.month, day.day);
    return _events[dateKey] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    final selectedEvents = _selectedDay != null
        ? _getEventsForDay(_selectedDay!)
        : [];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kalender Tugas"),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Column(
        children: [
          // KALENDER
          Card(
            margin: const EdgeInsets.all(16),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: TableCalendar(
                firstDay: DateTime.now().subtract(
                  const Duration(days: 365 * 5),
                ),
                lastDay: DateTime.now().add(const Duration(days: 365 * 5)),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) {
                  return isSameDay(_selectedDay, day);
                },
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
                onFormatChanged: (format) {
                  // Tidak perlu state update
                },
                onPageChanged: (focusedDay) {
                  setState(() {
                    _focusedDay = focusedDay;
                  });
                },
                eventLoader: _getEventsForDay,
                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Colors.deepPurple.shade100,
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: Colors.deepPurple,
                    shape: BoxShape.circle,
                  ),
                  todayTextStyle: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                  selectedTextStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  weekendTextStyle: const TextStyle(color: Colors.red),
                  outsideDaysVisible: false,
                  markerDecoration: BoxDecoration(
                    color: Colors.deepPurple.shade300,
                    shape: BoxShape.circle,
                  ),
                  markerSize: 6,
                  markerMargin: const EdgeInsets.symmetric(horizontal: 1),
                ),
                headerStyle: HeaderStyle(
                  formatButtonVisible: true,
                  formatButtonShowsNext: false,
                  formatButtonDecoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  formatButtonTextStyle: const TextStyle(color: Colors.white),
                  titleCentered: true,
                  titleTextStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                  leftChevronIcon: const Icon(
                    Icons.chevron_left,
                    color: Colors.deepPurple,
                  ),
                  rightChevronIcon: const Icon(
                    Icons.chevron_right,
                    color: Colors.deepPurple,
                  ),
                ),
                daysOfWeekStyle: const DaysOfWeekStyle(
                  weekdayStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  weekendStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
              ),
            ),
          ),

          // HEADER TANGGAL
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedDay != null
                      ? "Tugas untuk ${_formatDate(_selectedDay!)}"
                      : "Pilih tanggal",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  color: Colors.deepPurple,
                  onPressed: _refreshEvents,
                ),
              ],
            ),
          ),

          // DAFTAR TUGAS
          Expanded(
            child: selectedEvents.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: selectedEvents.length,
                    itemBuilder: (context, index) {
                      final todo = selectedEvents[index];
                      return _buildTodoCard(todo, index);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTodoDialog,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_note, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          const Text(
            "Tidak ada tugas untuk hari ini",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Text(
            _selectedDay != null
                ? "Tambahkan tugas untuk ${_formatDate(_selectedDay!)}"
                : "Pilih tanggal untuk melihat tugas",
            style: const TextStyle(fontSize: 14, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTodoCard(Todo todo, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: todo.isDone ? Colors.green.shade200 : Colors.orange.shade200,
          width: 1,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: todo.isDone ? Colors.green.shade50 : Colors.orange.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: todo.isDone ? Colors.green : Colors.orange,
              width: 2,
            ),
          ),
          child: Center(
            child: Text(
              (index + 1).toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: todo.isDone ? Colors.green : Colors.orange,
              ),
            ),
          ),
        ),
        title: Text(
          todo.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            decoration: todo.isDone
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: todo.isDone ? Colors.grey : Colors.black87,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (todo.description != null && todo.description!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  todo.description!,
                  style: TextStyle(
                    color: todo.isDone ? Colors.grey.shade600 : Colors.black54,
                    decoration: todo.isDone
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            if (todo.date != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatTime(todo.date!),
                      style: const TextStyle(fontSize: 12, color: Colors.blue),
                    ),
                  ],
                ),
              ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: todo.isDone
                    ? Colors.green.shade50
                    : Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: todo.isDone
                      ? Colors.green.shade200
                      : Colors.orange.shade200,
                ),
              ),
              child: Text(
                todo.isDone ? "Selesai" : "Tertunda",
                style: TextStyle(
                  fontSize: 12,
                  color: todo.isDone ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                todo.isDone ? Icons.undo : Icons.check,
                color: todo.isDone ? Colors.orange : Colors.green,
              ),
              onPressed: () => _toggleTodoStatus(todo),
            ),
          ],
        ),
        onTap: () => _showTodoDetails(todo),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final today = DateTime.now();

    if (isSameDay(date, today)) {
      return "Hari Ini";
    } else if (isSameDay(date, today.add(const Duration(days: 1)))) {
      return "Besok";
    } else if (isSameDay(date, today.subtract(const Duration(days: 1)))) {
      return "Kemarin";
    } else {
      return "${date.day}/${date.month}/${date.year}";
    }
  }

  String _formatTime(DateTime date) {
    return "${date.day}/${date.month}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
  }

  void _refreshEvents() {
    _loadEvents();

    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      const SnackBar(
        content: Text("Data kalender diperbarui"),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _toggleTodoStatus(Todo todo) {
    final todoProvider = context.read<TodoProvider>();

    if (todo.id != null) {
      todoProvider.toggleStatus(todo.id!).then((_) {
        if (mounted) {
          _loadEvents();
        }
      });
    }
  }

  void _showTodoDetails(Todo todo) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          todo.title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (todo.description != null && todo.description!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    todo.description!,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              if (todo.date != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  // child: Row(
                  //   children: [
                  //     const Icon(
                  //       Icons.calendar_today,
                  //       size: 16,
                  //       color: Colors.blue,
                  //     ),

                  //     const SizedBox(width: 8),
                  //     Text(
                  //       "Deadline: ${_formatTime(todo.createdAt!)}",
                  //       style: const TextStyle(fontSize: 14),
                  //     ),
                  //   ],
                  // ),
                ),
              if (todo.createdAt != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.green,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Dibuat: ${_formatTime(todo.createdAt!)}",
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              Row(
                children: [
                  Icon(
                    Icons.circle,
                    size: 16,
                    color: todo.isDone ? Colors.green : Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    todo.isDone ? "Status: Selesai" : "Status: Tertunda",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: todo.isDone ? Colors.green : Colors.orange,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }

  void _showAddTodoDialog() {
    if (_selectedDay == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pilih tanggal terlebih dahulu"),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    _showAddDialog(_selectedDay!);
  }

  void _showAddDialog(DateTime selectedDate) {
    final titleController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        DateTime tempSelectedDate = selectedDate;

        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text(
                "Tambah Tugas Baru",
                style: TextStyle(color: Colors.deepPurple),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: "Judul Tugas",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.title),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: descController,
                      decoration: const InputDecoration(
                        labelText: "Deskripsi (opsional)",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.description),
                      ),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 16),
                    ListTile(
                      leading: const Icon(
                        Icons.calendar_today,
                        color: Colors.blue,
                      ),
                      title: const Text("Tanggal Tugas"),
                      subtitle: Text(_formatDate(tempSelectedDate)),
                      trailing: IconButton(
                        icon: const Icon(Icons.edit_calendar),
                        onPressed: () async {
                          final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: tempSelectedDate,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (pickedDate != null && mounted) {
                            setState(() {
                              tempSelectedDate = pickedDate;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Batal"),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Judul tugas harus diisi"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    _saveNewTodo(
                      title: titleController.text,
                      description: descController.text,
                      date: tempSelectedDate,
                    );

                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                  child: const Text(
                    "Simpan",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _saveNewTodo({
    required String title,
    required String description,
    required DateTime date,
  }) {
    final userProvider = context.read<UserProvider>();
    final todoProvider = context.read<TodoProvider>();

    if (userProvider.user?.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("User tidak ditemukan"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Gunakan method addTodo dari TodoProvider Anda
    todoProvider
        .addTodo(
          userId: userProvider.user!.id!,
          title: title,
          description: description.isNotEmpty ? description : null,
          date: date,
        )
        .then((_) {
          if (mounted) {
            _loadEvents();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Tugas berhasil ditambahkan"),
                backgroundColor: Colors.green,
              ),
            );
          }
        })
        .catchError((error) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Error: $error"),
                backgroundColor: Colors.red,
              ),
            );
          }
        });
  }
}
