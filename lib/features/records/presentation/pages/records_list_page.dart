import 'package:material_ui/material_ui.dart';

class RecordsListPage extends StatelessWidget {
  const RecordsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FieldLog')),
      body: const Center(child: Text('Nenhum registro ainda')),
    );
  }
}
