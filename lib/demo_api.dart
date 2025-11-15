import 'package:dio/dio.dart';
import 'task_api_service.dart';
import 'task_api_model.dart';

// Tambahkan BaseOptions agar tidak warning
final dio = Dio(BaseOptions(
  baseUrl: 'https://example.com/api/', // samakan dengan RestApi
));

// Buat instance API dengan baseUrl
final api = TaskApiService(dio);

Future<void> demoApi() async {
  // created bisa null → gunakan penanganan aman
  final created = await api.createTask(
    TaskDto(title: 'Belajar Retrofit'),
  );

  // created.id seharusnya tidak null jika API mengembalikan ID
  final createdId = created.id!;
  
  // GET semua task
  final list = await api.getTasks();

  // GET task by ID
  final detail = await api.getTaskById(createdId);

  // UPDATE task
  final updated = await api.updateTask(
    createdId,
    TaskDto(
      id: createdId,
      title: 'Update',
      isCompleted: true,
    ),
  );

  // DELETE task
  await api.deleteTask(createdId);
}
