import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InputProgress extends StatefulWidget {
  const InputProgress({super.key});

  @override
  State<InputProgress> createState() => _InputProgressState();
}

class _InputProgressState extends State<InputProgress> {
  final TextEditingController latihan = TextEditingController();
  final TextEditingController repetisi = TextEditingController();
  final TextEditingController beban = TextEditingController();

  String hariLatihan = 'Dada';

  Future<void> simpanData() async {
    final prefs = await SharedPreferences.getInstance();

    final data =
        '$hariLatihan | ${latihan.text} | ${repetisi.text}x | ${beban.text} kg';

    List<String> list = prefs.getStringList('latihan_member') ?? [];
    list.add(data);

    await prefs.setStringList('latihan_member', list);

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Latihan')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField(
              value: hariLatihan,
              items: const [
                DropdownMenuItem(value: 'Dada', child: Text('Dada')),
                DropdownMenuItem(value: 'Punggung', child: Text('Punggung')),
                DropdownMenuItem(value: 'Biceps', child: Text('Biceps')),
                DropdownMenuItem(value: 'Triceps', child: Text('Triceps')),
                DropdownMenuItem(value: 'Kaki', child: Text('Kaki')),
              ],
              onChanged: (v) => setState(() => hariLatihan = v!),
              decoration: const InputDecoration(labelText: 'Hari Latihan'),
            ),
            TextField(
              controller: latihan,
              decoration: const InputDecoration(labelText: 'Nama Latihan'),
            ),
            TextField(
              controller: repetisi,
              decoration: const InputDecoration(labelText: 'Repetisi'),
            ),
            TextField(
              controller: beban,
              decoration: const InputDecoration(labelText: 'Beban (kg)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: simpanData,
              child: const Text('SIMPAN'),
            ),
          ],
        ),
      ),
    );
  }
}
