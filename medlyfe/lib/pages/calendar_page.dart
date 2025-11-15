import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:animate_do/animate_do.dart';
import 'package:intl/intl.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});
  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  Map<String, List<Map<String, String>>> _events = {};
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final TextEditingController _titleCtrl = TextEditingController();
  TimeOfDay? _picked;

  @override
  void initState() {
    super.initState();
    _load();
  }

  String _key(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('medlyfe_calendar_v2');
    if (raw != null) {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      setState(() {
        _events = decoded.map(
          (k, v) => MapEntry(
            k,
            List<Map<String, String>>.from(
              (v as List).map((e) => Map<String, String>.from(e)),
            ),
          ),
        );
      });
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('medlyfe_calendar_v2', jsonEncode(_events));
  }

  List<Map<String, String>> _eventsFor(DateTime d) => _events[_key(d)] ?? [];

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (t != null) setState(() => _picked = t);
  }

  void _add(DateTime date) {
    _titleCtrl.clear();
    _picked = null;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Appointment'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _picked == null ? 'No time' : _picked!.format(context),
                  ),
                ),
                TextButton(
                  onPressed: _pickTime,
                  child: const Text('Pick time'),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final title = _titleCtrl.text.trim();
              if (title.isEmpty || _picked == null) return;
              final key = _key(date);
              _events.putIfAbsent(key, () => []);
              _events[key]!.add({
                'title': title,
                'time': _picked!.format(context),
              });
              _save();
              setState(() {});
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _delete(DateTime d, Map<String, String> ev) {
    final key = _key(d);
    _events[key]?.remove(ev);
    if ((_events[key]?.isEmpty ?? true)) _events.remove(key);
    _save();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 700;
    final selected = _selectedDay ?? _focusedDay;
    final list = _eventsFor(selected);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 34),
            const SizedBox(width: 8),
            const Text('Calendar'),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 4, 14, 22), Color.fromARGB(255, 2, 8, 12)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: wide ? 60 : 14,
              vertical: 18,
            ),
            child: Column(
              children: [
                FadeInDown(
                  child: TableCalendar(
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (d) => isSameDay(d, _selectedDay),
                    onDaySelected: (s, f) {
                      setState(() {
                        _selectedDay = s;
                        _focusedDay = f;
                      });
                    },
                    eventLoader: _eventsFor,
                    headerStyle: const HeaderStyle(
                      titleCentered: true,
                      formatButtonVisible: false,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Appointments for ${DateFormat.yMMMd().format(selected)}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _add(selected),
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (list.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        'No appointments',
                        style: TextStyle(color: const Color.fromARGB(255, 107, 18, 18)),
                      ),
                    ),
                  ),
                ...list
                    .map(
                      (ev) => FadeInUp(
                        child: Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: const Icon(Icons.event),
                            title: Text(ev['title'] ?? ''),
                            subtitle: Text(ev['time'] ?? ''),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _delete(selected, ev),
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
