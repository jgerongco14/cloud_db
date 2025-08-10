import 'package:cloud_db/src/core/models/AttendanceRecord.dart';

// attendance_ui.dart (UI updated to work with name + date + status model)
// Compatible with your classes:
//   - AttendanceRecord (id, name, date, status, note?)
//   - AttendanceRepo with create/list/update/delete/toggleStatus shown in your snippet
//
// How to use:
//   1) Provide an instance of AttendanceRepo when building AttendanceListScreen.
//   2) Example in main.dart:
//        final pb = PocketBase('http://127.0.0.1:8090');
//        final repo = AttendanceRepo(pb);
//        runApp(MaterialApp(home: AttendanceListScreen(repo: repo)));

// NOTE: We don't import AttendanceRepo directly here to avoid path coupling.
// Pass it in from your app. Define a minimal interface the widget needs.
abstract class IAttendanceRepo {
  Future<AttendanceRecord> create({
    required String name,
    required DateTime date,
    required String status,
    String? note,
  });
  Future<List<AttendanceRecord>> list({
    String? name,
    DateTime? onDate,
    DateTime? from,
    DateTime? to,
  });
  Future<AttendanceRecord> update(String id, {String? status, String? note});
  Future<void> delete(String id);
  Future<AttendanceRecord> toggleStatus(String id, String current);
}
