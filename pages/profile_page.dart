import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/todo_provider.dart';
import '../models/todo_model.dart';
import 'edit_profile_page.dart';
import 'calendar_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final todoProvider = Provider.of<TodoProvider>(context);
    final user = userProvider.user;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_off, size: 60, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                "Silakan login terlebih dahulu",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    // Ambil data dari todoProvider
    final List<Todo> recentTodos = todoProvider.todos.take(5).toList();
    final int completedTodos = todoProvider.todos
        .where((todo) => todo.isDone)
        .length;
    final int pendingTodos = todoProvider.todos
        .where((todo) => !todo.isDone)
        .length;

    // Generate weekly stats
    final List<double> weeklyStats = _generateWeeklyStats(todoProvider.todos);

    return Scaffold(
      backgroundColor: const Color(0xfff5f7ff),
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Refresh data
              todoProvider.loadTodosByUser(user.id!);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =======================
            // HEADER: PHOTO + USERNAME
            // =======================
            Row(
              children: [
                // Photo Profile
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade100,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: Colors.deepPurple, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withAlpha(50),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(width: 20),
                // Username Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.username,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "@${user.username.toLowerCase()}",
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Total Todo: ${todoProvider.todos.length}",
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // =======================
            // RINGKASAN todo terbaru
            // =======================
            const Text(
              "Todo Terbaru",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: recentTodos.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.note_add, size: 50, color: Colors.grey),
                            SizedBox(height: 10),
                            Text(
                              "Belum ada todo",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: recentTodos.map((todo) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              Icon(
                                todo.isDone
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                color: todo.isDone
                                    ? Colors.green
                                    : Colors.orange,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      todo.title,
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: todo.isDone
                                            ? Colors.grey
                                            : Colors.black87,
                                        decoration: todo.isDone
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                      ),
                                    ),
                                    if (todo.description != null &&
                                        todo.description!.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 2),
                                        child: Text(
                                          todo.description!,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: todo.isDone
                                                ? Colors.grey
                                                : Colors.black54,
                                            decoration: todo.isDone
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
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
                        );
                      }).toList(),
                    ),
            ),

            const SizedBox(height: 32),

            // =======================
            // STATISTIK BOX: SELESAI & TERTUNDA
            // =======================
            Row(
              children: [
                // Box Todo Selesai
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.green.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withAlpha(40),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.green.shade700,
                          size: 40,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Selesai",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.green.shade800,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "$completedTodos",
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${todoProvider.todos.isNotEmpty ? (completedTodos / todoProvider.todos.length * 100).toStringAsFixed(1) : 0}%",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                // Box Todo Tertunda
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.orange.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withAlpha(40),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.pending_actions,
                          color: Colors.orange.shade700,
                          size: 40,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Tertunda",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.orange.shade800,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "$pendingTodos",
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${todoProvider.todos.isNotEmpty ? (pendingTodos / todoProvider.todos.length * 100).toStringAsFixed(1) : 0}%",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.orange.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // =======================
            // GRAFIK PRODUKTIVITAS MINGGUAN
            // =======================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.insights, color: Colors.deepPurple, size: 20),
                      SizedBox(width: 8),
                      Text(
                        "Statistik 7 Hari Terakhir",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Todo yang diselesaikan per hari",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 24),

                  // Container untuk grafik
                  SizedBox(
                    height: 200,
                    child: Column(
                      children: [
                        // Y-axis labels
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(
                                width: 30,
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: List.generate(5, (index) {
                                    final maxValue = weeklyStats.isNotEmpty
                                        ? weeklyStats.reduce(
                                            (a, b) => a > b ? a : b,
                                          )
                                        : 1;
                                    final value = (maxValue * (4 - index) / 4)
                                        .ceil()
                                        .toDouble();
                                    return Text(
                                      '${value.toInt()}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.black54,
                                      ),
                                    );
                                  }).reversed.toList(),
                                ),
                              ),
                              const SizedBox(width: 10),
                              // Grafik bars
                              Expanded(
                                child: Column(
                                  children: [
                                    // Chart area
                                    Expanded(
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: weeklyStats.map((value) {
                                          final maxValue =
                                              weeklyStats.isNotEmpty
                                              ? weeklyStats.reduce(
                                                  (a, b) => a > b ? a : b,
                                                )
                                              : 1;
                                          final heightPercentage = maxValue > 0
                                              ? value / maxValue
                                              : 0;
                                          final barHeight =
                                              150.0 * heightPercentage;

                                          return Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              Container(
                                                width: 20,
                                                height: barHeight,
                                                decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      Colors
                                                          .deepPurple
                                                          .shade300,
                                                      Colors.deepPurple,
                                                    ],
                                                    begin: Alignment.topCenter,
                                                    end: Alignment.bottomCenter,
                                                  ),
                                                  borderRadius:
                                                      const BorderRadius.only(
                                                        topLeft:
                                                            Radius.circular(4),
                                                        topRight:
                                                            Radius.circular(4),
                                                      ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.deepPurple
                                                          .withAlpha(50),
                                                      blurRadius: 4,
                                                      offset: const Offset(
                                                        0,
                                                        2,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                '${value.toInt()}',
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  color: Colors.deepPurple,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    // X-axis labels
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: const [
                                        Text(
                                          "Sen",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        Text(
                                          "Sel",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        Text(
                                          "Rab",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        Text(
                                          "Kam",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        Text(
                                          "Jum",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        Text(
                                          "Sab",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        Text(
                                          "Ming",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ],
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
                ],
              ),
            ),

            const SizedBox(height: 32),

            // =======================
            // TOMBOL AKSI
            // =======================
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const EditProfilePage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 4,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.edit, color: Colors.white, size: 20),
                        SizedBox(width: 10),
                        Text(
                          "Edit Profile",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      // Navigasi ke halaman kalender
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CalendarPage()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      side: BorderSide(color: Colors.deepPurple.shade300),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_month,
                          color: Colors.deepPurple.shade700,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "Lihat Kalender",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.deepPurple.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Helper method untuk generate weekly stats
  List<double> _generateWeeklyStats(List<Todo> todos) {
    final now = DateTime.now();
    final List<double> stats = List.filled(7, 0);

    for (var todo in todos) {
      if (todo.isDone && todo.date != null) {
        final todoDate = todo.date!;

        // Cek apakah todo selesai dalam 7 hari terakhir
        for (int i = 0; i < 7; i++) {
          final day = now.subtract(Duration(days: i));
          if (todoDate.year == day.year &&
              todoDate.month == day.month &&
              todoDate.day == day.day) {
            stats[6 - i] += 1;
            break;
          }
        }
      }
    }

    return stats;
  }
}
