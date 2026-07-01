import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'src/app.dart';
import 'src/bloc/user/user_bloc.dart';
import 'src/bloc/user/user_event.dart';
import 'src/data/repositories/user_repository.dart';

void main() {
  final repository = UserRepository();

  runApp(
    RepositoryProvider.value(
      value: repository,
      child: BlocProvider(
        create: (_) => UserBloc(repository: repository)..add(const UserFetchRequested()),
        child: const App(),
        
      ),
    ),
  );
}
