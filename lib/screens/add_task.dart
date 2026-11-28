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

    // Merubah template tanggal menjadi datetime
    DateTime? _parseManualDate(String input) {
        final parts = input.trim().split(RegExp(r'[/\-]'));
        if (parts.length != 3) return null;
        final day = int.tryParse(parts[0]);
        final month = int.tryParse(parts[1]);
        final year = int.tryParse(parts[2]);
        if (day == null || month == null || year == null) return null;
        if (month < 1 || month > 12 || day < 1 || day > 31) return null;
        return DateTime(year, month, day);
    }

    // Menghitung selisih hari
    String _getRemainingDays(DateTime due) {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final diff = due.difference(today).inDays;

        if (diff < 0) return 'Terlewat ${diff.abs()} hari';
        if (diff == 0) return 'Hari ini';
        return 'Sisa $diff hari';
    }

    Future<void> _save() async {
        final title = _titleCtrl.text.trim();
        if (title.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Judul tugas wajib diisi!')));
            return;
        }

        final rawDate = _dateCtrl.text.trim();
        DateTime? parsedDate;
        if (rawDate.isNotEmpty) {
            parsedDate = _parseManualDate(rawDate);
            if (parsedDate == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Format tanggal salah! Gunakan DD/MM/YYYY')),
                );
                return;
            }
        }

        try {
            final createdTask = await ApiService.createTask(
                title: title,
                description: _descCtrl.text.trim(),
                priority: _priority,
                dueDate: parsedDate,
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

                                        // Tenggat Waktu (Ketik Manual)
                                        const Text('Tenggat Waktu', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: ColorPalette.textDark)),
                                        const SizedBox(height: 8),
                                        SizedBox(
                                            height: 48,
                                            child: TextField(
                                                controller: _dateCtrl,
                                                keyboardType: TextInputType.datetime,
                                                decoration: _fieldStyle(
                                                    'DD/MM/YYYY (contoh: 30/11/2026)',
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
