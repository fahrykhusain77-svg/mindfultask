import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/todo_model.dart';
import '../providers/todo_provider.dart';

class EditTodoPage extends StatefulWidget {
  final Todo todo;

  const EditTodoPage({super.key, required this.todo});

  @override
  State<EditTodoPage> createState() => _EditTodoPageState();
}

class _EditTodoPageState extends State<EditTodoPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleC;
  late TextEditingController _descC;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _titleC = TextEditingController(text: widget.todo.title);
    _descC = TextEditingController(text: widget.todo.description ?? '');
    _selectedDate = widget.todo.date ?? DateTime.now();
  }

  @override
  void dispose() {
    _titleC.dispose();
    _descC.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (d != null) {
      setState(() => _selectedDate = d);
    }
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;

    // 🔥 BUAT Todo BARU (immutable pattern)
    final updatedTodo = Todo(
      id: widget.todo.id, // WAJIB
      userId: widget.todo.userId, // WAJIB
      title: _titleC.text.trim(),
      description: _descC.text.trim(),
      date: _selectedDate,
      createdAt: widget.todo.createdAt,
      isDone: widget.todo.isDone,
    );

    await context.read<TodoProvider>().updateTodo(updatedTodo);

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate =
        "${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Tugas"),
        elevation: 0,
        backgroundColor: Theme.of(context).primaryColor.withValues(
          alpha: 26,
        ), // Fixed: Replaced withOpacity with withValues
        foregroundColor: Theme.of(context).primaryColor,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).primaryColor.withValues(
                alpha: 13,
              ), // Fixed: Replaced withOpacity with withValues
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: SingleChildScrollView(
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Edit Detail Tugas",
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _titleC,
                          decoration: InputDecoration(
                            labelText: "Judul",
                            hintText: "Masukkan judul tugas",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: const Icon(Icons.title),
                            filled: true,
                            fillColor: Colors.grey.shade50,
                          ),
                          validator: (v) => v == null || v.trim().isEmpty
                              ? "Judul wajib diisi"
                              : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _descC,
                          maxLines: 4,
                          decoration: InputDecoration(
                            labelText: "Deskripsi",
                            hintText: "Masukkan deskripsi tugas (opsional)",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: const Icon(Icons.description),
                            filled: true,
                            fillColor: Colors.grey.shade50,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calendar_today,
                                color: Colors.grey,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  "Tanggal: $formattedDate",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                              ElevatedButton.icon(
                                icon: const Icon(Icons.edit_calendar),
                                label: const Text("Pilih"),
                                onPressed: _pickDate,
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.save),
                            label: const Text("Simpan Perubahan"),
                            onPressed: _save,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
