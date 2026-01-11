import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'input_progress.dart';
import '../login_screen.dart';

class TrainerHome extends StatefulWidget {
  const TrainerHome({super.key});

  @override
  State<TrainerHome> createState() => _TrainerHomeState();
}

class _TrainerHomeState extends State<TrainerHome> {
  List<String> latihanMember = [];

  @override
  void initState() {
    super.initState();
    loadLatihan();
  }

  Future<void> loadLatihan() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      latihanMember = prefs.getStringList('latihan_member') ?? [];
    });
  }

  Future<void> hapusLatihan(int index) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      latihanMember.removeAt(index);
      prefs.setStringList('latihan_member', latihanMember);
    });
  }

  Future<void> resetLatihan() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('latihan_member');
    setState(() {
      latihanMember.clear();
    });
  }

  void logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Trainer Dashboard'),
        backgroundColor: Colors.blue[900],
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset Semua Latihan',
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Reset Semua Latihan'),
                  content: const Text(
                      'Apakah Anda yakin ingin menghapus semua data latihan?'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Batal')),
                    TextButton(
                        onPressed: () {
                          resetLatihan();
                          Navigator.pop(context);
                        },
                        child: const Text(
                          'Reset',
                          style: TextStyle(color: Colors.red),
                        )),
                  ],
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: logout,
          ),
        ],
      ),
      body: latihanMember.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.fitness_center, size: 80, color: Colors.blue[200]),
                  const SizedBox(height: 20),
                  const Text(
                    'Belum ada data latihan',
                    style: TextStyle(fontSize: 20, color: Colors.black54),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: latihanMember.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  shadowColor: Colors.blueAccent.withOpacity(0.3),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.fitness_center,
                          color: Colors.blueAccent),
                    ),
                    title: Text(
                      latihanMember[index],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Hapus Latihan'),
                            content: const Text(
                                'Apakah Anda yakin ingin menghapus latihan ini?'),
                            actions: [
                              TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Batal')),
                              TextButton(
                                  onPressed: () {
                                    hapusLatihan(index);
                                    Navigator.pop(context);
                                  },
                                  child: const Text(
                                    'Hapus',
                                    style: TextStyle(color: Colors.redAccent),
                                  )),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue[900],
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const InputProgress()),
          );
          if (result == true) {
            loadLatihan();
          }
        },
      ),
    );
  }
}
