import 'package:flutter/material.dart';
import 'package:flutter_project_2/page/pertemuan_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final List<Pertemuan> pertemuanList = [
    const Pertemuan(
      title: 'Pertemuan 1',
      subtitle: 'Pengenalan Android',
    ),
    const Pertemuan(
      title: 'Pertemuan 2',
      subtitle: 'Widget & Button',
    ),
    const Pertemuan(
      title: 'Pertemuan 3',
      subtitle: 'Activity & Intent',
    ),
    const Pertemuan(
      title: 'Pertemuan 4',
      subtitle: 'Toast & AlertDialog',
    ),
    const Pertemuan(
      title: 'Pertemuan 5',
      subtitle: 'ListView',
    ),
    const Pertemuan(
      title: 'Pertemuan 6',
      subtitle: 'Checkbox',
    ),
    const Pertemuan(
      title: 'Pertemuan 7',
      subtitle: 'Radio Button',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pertemuan'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: pertemuanList.length,
        itemBuilder: (context, index) {
          final item = pertemuanList[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              leading: const Icon(Icons.list),
              title: Text(item.title),
              subtitle: Text(item.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PertemuanPage(pertemuan: item),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class Pertemuan {
  final String title;
  final String subtitle;

  const Pertemuan({
    required this.title,
    required this.subtitle,
  });
}