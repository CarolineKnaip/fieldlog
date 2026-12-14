import 'package:fieldlog/core/theme/app_theme.dart';
import 'package:fieldlog/features/records/presentation/pages/records_list_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const FieldLogApp());
}

class FieldLogApp extends StatelessWidget {
  const FieldLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FieldLog',
      theme: AppTheme.light(),
      home: const RecordsListPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
