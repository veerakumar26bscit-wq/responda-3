import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/progress_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ProgressService.instance.load();
  runApp(const RespondaApp());
}
