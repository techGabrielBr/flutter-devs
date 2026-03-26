import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'core/network/http_client.dart';
import 'core/storage/local_storage.dart';
import 'features/github/data/datasources/github_remote_datasource.dart';
import 'features/github/data/repositories/github_repository_impl.dart';
import 'features/github/presentation/bloc/profile_bloc.dart';
import 'features/github/presentation/bloc/repo_bloc.dart';
import 'features/github/presentation/bloc/search_bloc.dart';
import 'features/github/presentation/pages/home/home_page.dart';
import 'features/github/presentation/pages/profile/profile_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  runApp(MyApp(prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;

  const MyApp(this.prefs, {super.key});

  @override
  Widget build(BuildContext context) {
    final client = HttpClient(http.Client());
    final datasource = GithubRemoteDatasource(client);
    final repository = GithubRepositoryImpl(datasource);
    final storage = LocalStorage(prefs);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SearchBloc(repository, storage)),
        BlocProvider(create: (_) => ProfileBloc(repository)),
        BlocProvider(create: (_) => ReposBloc(repository)),
      ],
      child: MaterialApp(
        routes: {
          '/home': (_) => HomePage(),
          '/profile': (_) => ProfilePage(),
        },
        initialRoute: '/home',
      ),
    );
  }
}