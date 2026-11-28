import 'package:flutter/material.dart';
import 'package:oprec_mob/theme.dart';
import 'package:oprec_mob/widgets/background.dart';
import 'package:oprec_mob/widgets/stat_card.dart';
import 'package:oprec_mob/widgets/task_card.dart';
import 'package:oprec_mob/models/task_model.dart';
import 'package:oprec_mob/screens/add_task.dart';
import 'package:oprec_mob/services/services.dart';
import 'package:oprec_mob/screens/login.dart';

class DashboardScreen extends StatefulWidget {
    const DashboardScreen({super.key});

    @override
    State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
    final _searchController = TextEditingController();
    String _selectedFilter = 'Semua';
    String _searchQuery = '';

    String _username = 'Nama';
    bool _isLoading = true;
    List<TaskItem> _tasks = [];

    @override
    void initState() {
        super.initState();
        _loadData();
    }

    Future<void> _loadData() async {
        try {
            final name = await ApiService.getUsername();
            final tasks = await ApiService.getTasks();
            if (!mounted) return;
            setState(() {
                _username = name;
                _tasks = tasks;
                _isLoading = false;
            });
        } catch (_) {
            if (!mounted) return;
            setState(() => _isLoading = false);
        }
    }

    @override
    void dispose() {
        _searchController.dispose();
        super.dispose();
    }

    List<TaskItem> get _filteredTasks => _tasks.where((t) {
        final matchText = t.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            t.description.toLowerCase().contains(_searchQuery.toLowerCase());
        if (!matchText) return false;
        if (_selectedFilter == 'Pending') return !t.isCompleted;
        if (_selectedFilter == 'Completed') return t.isCompleted;
        return true;
    }).toList();

    @override
    Widget build(BuildContext context) {
        final visibleTasks = _filteredTasks;
        final completedCount = _tasks.where((t) => t.isCompleted).length;

        return Background(
            child: Stack(
                fit: StackFit.expand,
                children: [
                    SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(24, 20, 24, 100),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                                // Header
                                Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                                Text('Hallo, $_username', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: ColorPalette.textBlack)),
                                                const Text('Yuk, selesaikan tugasmu hari ini.', style: TextStyle(fontSize: 12, color: ColorPalette.subtitle)),
                                            ],
                                        ),
                                        GestureDetector(
                                            onTap: () async {
                                                await ApiService.logout();
                                                if (!context.mounted) return;
                                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                                            },
                                            child: const CircleAvatar(
                                                radius: 22,
                                                backgroundColor: ColorPalette.white,
                                                child: Icon(Icons.logout_rounded, size: 22, color: ColorPalette.textBlack),
                                            ),
                                        ),
                                    ],
                                ),
                                const SizedBox(height: 22),

                                // Search bar
                                SizedBox(
                                    height: 48,
                                    child: TextField(
                                        controller: _searchController,
                                        onChanged: (v) => setState(() => _searchQuery = v),
                                        style: const TextStyle(fontSize: 13),
                                        decoration: InputDecoration(
                                            hintText: 'Cari tugas',
                                            prefixIcon: Icon(Icons.search_rounded, size: 18, color: ColorPalette.textBlack.withValues(alpha: 0.5)),
                                        ),
                                    ),
                                ),
                                const SizedBox(height: 26),

                                //Stat card
                                Row(
                                    children: [
                                        StatCard(count: '${_tasks.length}', label: 'Total'),
                                        const SizedBox(width: 12),
                                        StatCard(count: '$completedCount', label: 'Selesai'),
                                        const SizedBox(width: 12),
                                        StatCard(count: '${_tasks.length - completedCount}', label: 'Tertunda'),
                                    ],
                                ),
                                const SizedBox(height: 24),

                                // Filter
                                Row(
                                    children: ['Semua', 'Pending', 'Completed'].map((filter) {
                                        final selected = _selectedFilter == filter;
                                        return Padding(
                                            padding: const EdgeInsets.only(right: 8),
                                            child: GestureDetector(
                                                onTap: () => setState(() => _selectedFilter = filter),
                                                child: Container(
                                                    height: 32,
                                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                        color: selected ? ColorPalette.primary : ColorPalette.white,
                                                        borderRadius: BorderRadius.circular(18),
                                                        border: Border.all(color: ColorPalette.border),
                                                    ),
                                                    child: Text(
                                                        filter,
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.w600,
                                                            color: selected ? ColorPalette.textBlack : ColorPalette.textBlack.withValues(alpha: 0.5),
                                                        ),
                                                    ),
                                                ),
                                            ),
                                        );
                                    }).toList(),
                                ),
                                const SizedBox(height: 24),

                                // Daftar tugas
                                const Text('Daftar tugas', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: ColorPalette.textBlack)),
                                const SizedBox(height: 16),
                                if (visibleTasks.isEmpty)
                                    const Center(child: Padding(padding: EdgeInsets.all(32), child: Text('Belum ada tugas.', style: TextStyle(color: ColorPalette.caption))))
                                else
                                    ListView.separated(
                                        shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: visibleTasks.length,
                                        separatorBuilder: (_, __) => const SizedBox(height: 15),
                                        itemBuilder: (_, i) {
                                            final task = visibleTasks[i];
                                            return TaskCard(
                                                task: task,
                                                onToggleComplete: () async {
                                                    final nextVal = !task.isCompleted;
                                                    setState(() => task.isCompleted = nextVal);
                                                    await ApiService.toggleTaskStatus(task.id, nextVal);
                                                },
                                                onDelete: () async {
                                                    setState(() => _tasks.removeWhere((t) => t.id == task.id));
                                                    await ApiService.deleteTask(task.id);
                                                },
                                            );
                                        },
                                    ),
                            ],
                        ),
                    ),

                    // Tombol tambah
                    Positioned(
                        left: 24,
                        bottom: 24,
                        child: GestureDetector(
                            onTap: () async {
                                final newTask = await Navigator.push<TaskItem>(
                                    context,
                                    MaterialPageRoute(builder: (_) => const AddTaskScreen()),
                                );
                                if (newTask != null) {
                                    setState(() {
                                        _tasks.insert(0, newTask);
                                    });
                                }
                            },
                            child: Container(
                                width: 84,
                                height: 47,
                                decoration: BoxDecoration(
                                    color: ColorPalette.primary,
                                    borderRadius: BorderRadius.circular(25),
                                    border: Border.all(color: ColorPalette.border),
                                ),
                                child: const Icon(Icons.add_rounded, size: 24, color: ColorPalette.white),
                            ),
                        ),
                    ),
                ],
            ),
        );
    }
}
