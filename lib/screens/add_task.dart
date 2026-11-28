import 'package:flutter/material.dart';
import 'package:oprec_mob/theme.dart';
import 'package:oprec_mob/widgets/background.dart';
import 'package:oprec_mob/models/task_model.dart';
import 'package:oprec_mob/services/services.dart';

class AddTaskScreen extends StatefulWidget {
    const AddTaskScreen({super.key});

    @override
    State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
    final _titleCtrl = TextEditingController();
    final _descCtrl = TextEditingController();
    final _dateCtrl = TextEditingController();
    String _priority = 'Medium';
    DateTime? _selectedDate;

    @override
    void dispose() {
        _titleCtrl.dispose();
        _descCtrl.dispose();
        _dateCtrl.dispose();
        super.dispose();
    }

    InputDecoration _fieldStyle(String hint, {double radius = 99, EdgeInsets? padding, Widget? suffix}) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 14, color: ColorPalette.textMuted),
        contentPadding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
        suffixIcon: suffix,
        filled: true,
        fillColor: ColorPalette.white,
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: const BorderSide(color: ColorPalette.inputBorderSlate),
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: const BorderSide(color: ColorPalette.circle, width: 1.5),
        ),
    );

    Future<void> _pickDate() async {
        final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: _selectedDate ?? DateTime.now(),
            firstDate: DateTime(2020),
            lastDate: DateTime(2100),
        );

        if (picked != null) {
            final day = picked.day.toString().padLeft(2, '0');
            final month = picked.month.toString().padLeft(2, '0');
            final year = picked.year.toString();
            setState(() {
                _selectedDate = picked;
                _dateCtrl.text = '$day/$month/$year';
            });
        }
    }

    Future<void> _save() async {
        final title = _titleCtrl.text.trim();
        if (title.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Judul tugas wajib diisi!')));
            return;
        }

        try {
            final createdTask = await ApiService.createTask(
                title: title,
                description: _descCtrl.text.trim(),
                priority: _priority,
                dueDate: _selectedDate,
            );
            if (!mounted) return;
            Navigator.pop(context, createdTask);
        } catch (e) {
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
        }
    }   

    @override
    Widget build(BuildContext context) {
        final priorities = {'Low': ColorPalette.lowText, 'Medium': ColorPalette.mediumColor, 'High': ColorPalette.highText};

        return Background(
            flipCircles: true,
            child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                        // Header
                        Row(
                            children: [
                                IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
                                const Text('Tugas Baru', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: ColorPalette.textDark)),
                            ],
                        ),
                        const SizedBox(height: 28),

                        // Form
                        Expanded(
                            child: SingleChildScrollView(
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                        SizedBox(height: 48, child: TextField(controller: _titleCtrl, decoration: _fieldStyle('Judul tugas'))),
                                        const SizedBox(height: 16),
                                        SizedBox(
                                            height: 110,
                                            child: TextField(
                                                controller: _descCtrl,
                                                maxLines: null,
                                                expands: true,
                                                textAlignVertical: TextAlignVertical.top,
                                                decoration: _fieldStyle('Deskripsi tugas (opsional)', radius: 20, padding: const EdgeInsets.all(16)),
                                            ),
                                        ),
                                        const SizedBox(height: 24),

                                        // Prioritas
                                        const Text('Prioritas', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: ColorPalette.textDark)),
                                        const SizedBox(height: 8),
                                        Row(
                                            children: priorities.entries.map((e) {
                                                final active = _priority == e.key;
                                                return Expanded(
                                                    child: Padding(
                                                        padding: EdgeInsets.only(right: e.key == 'High' ? 0 : 11),
                                                        child: GestureDetector(
                                                            onTap: () => setState(() => _priority = e.key),
                                                            child: Container(
                                                                height: 38,
                                                                alignment: Alignment.center,
                                                                decoration: BoxDecoration(
                                                                    color: active ? e.value : ColorPalette.white,
                                                                    borderRadius: BorderRadius.circular(99),
                                                                    border: active ? null : Border.all(color: e.value),
                                                                ),
                                                                child: Text(e.key, style: TextStyle(fontSize: 14, color: active ? ColorPalette.white : e.value)),
                                                            ),
                                                        ),
                                                    ),
                                                );
                                            }).toList(),
                                        ),
                                        const SizedBox(height: 24),

                                        // Tenggat Waktu
                                        const Text('Tenggat Waktu', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: ColorPalette.textDark)),
                                        const SizedBox(height: 8),
                                        SizedBox(
                                            height: 48,
                                            child: TextField(
                                                controller: _dateCtrl,
                                                readOnly: true,
                                                onTap: _pickDate,
                                                decoration: _fieldStyle(
                                                    'Pilih tanggal tenggat',
                                                    suffix: const Icon(Icons.calendar_today_outlined, size: 20, color: ColorPalette.subtitle),
                                                ),
                                            ),
                                        ),
                                    ],
                                ),
                            ),
                        ),

                        // Tombol simpan
                        SizedBox(
                            height: 44,
                            child: ElevatedButton(
                                onPressed: _save,
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: ColorPalette.primary,
                                    foregroundColor: ColorPalette.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
                                ),
                                child: const Text('Simpan', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                            ),
                        ),
                    ],
                ),
            ),
        );
    }
}
