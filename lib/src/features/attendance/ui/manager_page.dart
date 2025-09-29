import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../attendance_repository.dart';

final attendanceRepositoryProvider = Provider((ref) => AttendanceRepository());

class ManagerPage extends ConsumerStatefulWidget {
  const ManagerPage({super.key});

  @override
  ConsumerState<ManagerPage> createState() => _ManagerPageState();
}

class _ManagerPageState extends ConsumerState<ManagerPage> {
  late Future<Map<String, double>> _future;

  @override
  void initState() {
    super.initState();
    _future = ref.read(attendanceRepositoryProvider).computePercentages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Attendance Manager')),
      body: FutureBuilder<Map<String, double>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done)
            return const Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final data = snap.data ?? {};
          if (data.isEmpty)
            return const Center(child: Text('No attendance data'));

          final entries = data.entries.toList();
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: entries.length,
                    itemBuilder: (context, idx) {
                      final e = entries[idx];
                      return ListTile(
                        title: Text('User: ${e.key}'),
                        subtitle: Text(
                          'Attendance: ${e.value.toStringAsFixed(1)}%',
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: 200,
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      barGroups: entries
                          .asMap()
                          .entries
                          .map(
                            (entry) => BarChartGroupData(
                              x: entry.key,
                              barRods: [
                                BarChartRodData(
                                  toY: entry.value.value,
                                  width: 14,
                                ),
                              ],
                            ),
                          )
                          .toList(),
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (i, meta) {
                              final idx = i.toInt();
                              final label = idx >= 0 && idx < entries.length
                                  ? entries[idx].key
                                  : '';
                              // fl_chart 1.x SideTitleWidget signature changed; return a simple widget instead
                              return Padding(
                                padding: const EdgeInsets.only(top: 4.0),
                                child: Text(
                                  label,
                                  style: const TextStyle(fontSize: 10),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
