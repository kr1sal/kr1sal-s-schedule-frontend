import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';

import '../../features/tasks/data/datasources/task_local_data_source.dart';
import '../../features/tasks/data/datasources/task_remote_data_source.dart';
import '../../features/tasks/data/repositories/task_repository_impl.dart';
import '../../features/tasks/domain/repositories/task_repository.dart';
import '../../features/tasks/domain/usecases/create_task.dart';
import '../../features/tasks/domain/usecases/delete_task.dart';
import '../../features/tasks/domain/usecases/get_tasks.dart';
import '../../features/tasks/domain/usecases/update_task_status.dart';
import '../../features/tasks/presentation/bloc/task_bloc.dart';
import '../network/dio_client.dart';

final injector = GetIt.instance;

Future<void> setupInjector() async {
  final box = await Hive.openBox<String>(TaskLocalDataSourceImpl.boxName);
  injector.registerLazySingleton<Box<String>>(() => box);

  injector.registerLazySingleton(DioClient.create);

  injector.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(injector()),
  );
  injector.registerLazySingleton<TaskRemoteDataSource>(
    () => TaskRemoteDataSourceImpl(injector()),
  );

  injector.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(
      remoteDataSource: injector(),
      localDataSource: injector(),
    ),
  );

  injector.registerLazySingleton(() => GetTasks(injector()));
  injector.registerLazySingleton(() => CreateTask(injector()));
  injector.registerLazySingleton(() => UpdateTaskStatus(injector()));
  injector.registerLazySingleton(() => DeleteTask(injector()));

  injector.registerFactory(
    () => TaskBloc(
      getTasks: injector(),
      createTask: injector(),
      updateTaskStatus: injector(),
      deleteTask: injector(),
    ),
  );
}
