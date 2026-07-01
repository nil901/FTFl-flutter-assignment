// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ftfl_task/src/app.dart';
import 'package:ftfl_task/src/bloc/user/user_bloc.dart';
import 'package:ftfl_task/src/bloc/user/user_event.dart';
import 'package:ftfl_task/src/data/repositories/user_repository.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    final repository = UserRepository();

    await tester.pumpWidget(
      RepositoryProvider.value(
        value: repository,
        child: BlocProvider(
          create: (_) => UserBloc(repository: repository)..add(const UserFetchRequested()),
          child: const App(),
        ),
      ),
    );

    expect(find.byType(Scaffold), findsWidgets);
    expect(find.text('Home'), findsOneWidget);
  });
}
