import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:animate_do/animate_do.dart';

class PrescriptionReminderPage extends StatefulWidget {
  const PrescriptionReminderPage({super.key});
  @override
  State<PrescriptionReminderPage> createState() =>
      _PrescriptionReminderPageState();
}

class _PrescriptionReminderPageState extends State<PrescriptionReminderPage> {
  final TextEditingController _medCtrl = TextEditingController();
  TimeOfDay? _time;
  bool _repeat = false;
  List<Map<String, dynamic>> _reminders = [];
  late FlutterLocalNotificationsPlugin _plugin;
  int _nextId = 1;

  @override
  void initState() {
    super.initState();
    tz.initializeTimeZones();
    _plugin = FlutterLocalNotificationsPlugin();
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    _plugin.initialize(const InitializationSettings(android: androidInit));
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('medlyfe_reminders_v2') ?? [];
    final loaded = list
        .map((s) => Map<String, dynamic>.from(jsonDecode(s)))
        .toList();
    setState(() {
      _reminders = loaded;
      final ids = _reminders.map((e) => (e['id'] ?? 0) as int).toList();
      if (ids.isNotEmpty) _nextId = ids.reduce((a, b) => a > b ? a : b) + 1;
    });
    // Reschedule
    for (final r in _reminders) {
      _scheduleFromRecord(r);
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final enc = _reminders.map((r) => jsonEncode(r)).toList();
    await prefs.setStringList('medlyfe_reminders_v2', enc);
  }

  Future<void> _scheduleFromRecord(Map<String, dynamic> r) async {
    final hour = r['hour'] as int;
    final minute = r['minute'] as int;
    final id = r['id'] as int;
    final med = r['medicine'] as String;
    final repeat = r['repeat'] as bool;

    DateTime scheduled = DateTime.now();
    scheduled = DateTime(
      scheduled.year,
      scheduled.month,
      scheduled.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(DateTime.now()))
      scheduled = scheduled.add(const Duration(days: 1));
    final tzDt = tz.TZDateTime.from(scheduled, tz.local);

    final androidDetails = AndroidNotificationDetails(
      'med_channel',
      'Medicine',
      channelDescription: 'Medication reminders',
      importance: Importance.high,
      priority: Priority.high,
    );
    final details = NotificationDetails(android: androidDetails);
    await _plugin.zonedSchedule(
      id,
      '💊 Medication Reminder',
      med,
      tzDt,
      details,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: repeat ? DateTimeComponents.time : null,
    );
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (t != null) setState(() => _time = t);
  }

  Future<void> _add() async {
    final med = _medCtrl.text.trim();
    if (med.isEmpty || _time == null) return;
    final rec = {
      'id': _nextId,
      'medicine': med,
      'hour': _time!.hour,
      'minute': _time!.minute,
      'repeat': _repeat,
    };
    _nextId++;
    setState(() => _reminders.add(rec));
    await _save();
    await _scheduleFromRecord(rec);
    _medCtrl.clear();
    _time = null;
    _repeat = false;
  }

  Future<void> _delete(int idx) async {
    final rec = _reminders.removeAt(idx);
    await _save();
    await _plugin.cancel(rec['id'] as int);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 650;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 34),
            const SizedBox(width: 8),
            const Text('Prescription Reminders'),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 4, 34, 58), Color(0xFFE3F2FD)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: wide ? 80 : 18,
              vertical: 18,
            ),
            child: Column(
              children: [
                FadeInDown(
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: wide ? 120 : 90,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        TextField(
                          controller: _medCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Medicine name',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                _time == null
                                    ? 'No time selected'
                                    : _time!.format(context),
                              ),
                            ),
                            TextButton(
                              onPressed: _pickTime,
                              child: const Text('Pick'),
                            ),
                          ],
                        ),
                        CheckboxListTile(
                          value: _repeat,
                          onChanged: (v) =>
                              setState(() => _repeat = v ?? false),
                          title: const Text('Repeat daily'),
                        ),
                        ElevatedButton.icon(
                          onPressed: _add,
                          icon: const Icon(Icons.add),
                          label: const Text('Add Reminder'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Active reminders',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                ..._reminders.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final r = entry.value;
                  final t = TimeOfDay(
                    hour: r['hour'] as int,
                    minute: r['minute'] as int,
                  );
                  return FadeInUp(
                    child: Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: const Icon(Icons.medication),
                        title: Text(r['medicine']),
                        subtitle: Text(
                          '${t.format(context)} ${r['repeat'] ? "(Daily)" : ""}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _delete(idx),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
