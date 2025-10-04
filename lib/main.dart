// lib/main.dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Core
import 'core/theme/app_theme.dart';
import 'splash_page.dart';

// Feature: Auth
import 'features/auth/data/datasources/auth_local_data_source.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/check_auth_status.dart';
import 'features/auth/domain/usecases/login_user.dart';
import 'features/auth/domain/usecases/logout_user.dart';
import 'features/auth/domain/usecases/register_user.dart';
import 'features/auth/presentation/providers/auth_provider.dart';

// Feature: Players
import 'features/players/data/datasources/player_remote_data_source.dart';
import 'features/players/data/repositories/player_repository_impl.dart';
import 'features/players/domain/repositories/player_repository.dart';
import 'features/players/domain/usecases/delete_player.dart';
import 'features/players/domain/usecases/get_players.dart';
import 'features/players/presentation/providers/player_provider.dart';
import 'features/players/domain/usecases/create_player.dart'; // <-- IMPORTA EL NUEVO CASO DE USO


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --- INYECCIÓN DE DEPENDENCIAS ---
  final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  final http.Client client = http.Client();

  // Auth Dependencies
  final AuthRemoteDataSource authRemoteDataSource = AuthRemoteDataSourceImpl(client: client);
  final AuthLocalDataSource authLocalDataSource = AuthLocalDataSourceImpl(sharedPreferences: sharedPreferences);
  final AuthRepository authRepository = AuthRepositoryImpl(remoteDataSource: authRemoteDataSource, localDataSource: authLocalDataSource);
  final LoginUser loginUseCase = LoginUser(authRepository);
  final RegisterUser registerUseCase = RegisterUser(authRepository);
  final CheckAuthStatus checkAuthStatusUseCase = CheckAuthStatus(authRepository);
  final LogoutUser logoutUseCase = LogoutUser(authRepository);

  // Players Dependencies
  final PlayerRemoteDataSource playerRemoteDataSource = PlayerRemoteDataSourceImpl(client: client, sharedPreferences: sharedPreferences);
  final PlayerRepository playerRepository = PlayerRepositoryImpl(remoteDataSource: playerRemoteDataSource);
  final GetPlayers getPlayersUseCase = GetPlayers(playerRepository);
  final DeletePlayer deletePlayerUseCase = DeletePlayer(playerRepository);
  final CreatePlayer createPlayerUseCase = CreatePlayer(playerRepository);
  // --- FIN DE LA INYECCIÓN ---

  runApp(
    MyApp(
      authProvider: AuthProvider(
        loginUserUseCase: loginUseCase,
        registerUserUseCase: registerUseCase,
        checkAuthStatusUseCase: checkAuthStatusUseCase,
        logoutUserUseCase: logoutUseCase,
      ),
      playerProvider: PlayerProvider(
        getPlayersUseCase: getPlayersUseCase,
        createPlayerUseCase: createPlayerUseCase, // <-- INYECTA AQUÍ
        deletePlayerUseCase: deletePlayerUseCase,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthProvider authProvider;
  final PlayerProvider playerProvider;

  const MyApp({
    super.key,
    required this.authProvider,
    required this.playerProvider,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider.value(value: playerProvider),
      ],
      child: MaterialApp(
        title: 'Kings League App',
        theme: AppTheme.themeData,
        debugShowCheckedModeBanner: false,
        home: const SplashPage(),
      ),
    );
  }
}