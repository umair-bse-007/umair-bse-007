import 'package:file_picker/file_picker.dart';
import 'package:excel/excel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ExcelService {
  final supabase = Supabase.instance.client;

  Future<void> uploadExcel() async {
    final result = await FilePicker.platform
        .pickFiles(allowedExtensions: ['xlsx', 'csv'], type: FileType.custom);
    if (result != null) {
      var bytes = result.files.single.bytes;
      var excel = Excel.decodeBytes(bytes!);
      for (var row in excel['Sheet1'].rows.skip(1)) {
        await supabase.from('users').insert({
          'name': row[0]?.value.toString(),
          'email': row[1]?.value.toString(),
          'batch_id': row[2]?.value.toString(),
          'department_id': row[3]?.value.toString(),
          'advisor_email': row[4]?.value.toString(),
          'role': 'student',
        });
      }
    }
  }
}