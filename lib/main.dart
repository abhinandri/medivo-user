import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'package:user_app/firebase_options.dart';
import 'package:user_app/user/core/services/notification_service.dart';
import 'package:user_app/user/core/utils/app_navigator.dart';
import 'package:user_app/user/data/data_resources/ai_remote_data_source.dart';
import 'package:user_app/user/data/data_resources/appointment_remote_datasource.dart';
import 'package:user_app/user/data/data_resources/chat_remote_datasource.dart';
import 'package:user_app/user/data/data_resources/notification_remote_datasource.dart';
import 'package:user_app/user/data/data_resources/user_auth_remote_ds.dart';
import 'package:user_app/user/data/respositories/ai_repository_impl.dart';
import 'package:user_app/user/data/respositories/appointment_repository_impl.dart';
import 'package:user_app/user/data/respositories/chat_repository_impl.dart';
import 'package:user_app/user/data/respositories/doctor_repository_impl.dart';
import 'package:user_app/user/data/respositories/notification_repository_impl.dart';
import 'package:user_app/user/data/respositories/user_auth_repository_impl.dart';
import 'package:user_app/user/domain/repositories/ai_repository.dart';
import 'package:user_app/user/domain/repositories/notification_repository.dart';
import 'package:user_app/user/domain/usecases/get_approved_doctors.dart';
import 'package:user_app/user/domain/usecases/get_message.dart';
import 'package:user_app/user/domain/usecases/google_signin_usercase.dart';
import 'package:user_app/user/domain/usecases/send_message.dart';
import 'package:user_app/user/domain/usecases/user_login.dart';
import 'package:user_app/user/domain/usecases/user_signup.dart';
import 'package:user_app/user/presentation/bloc/ai_symptom_checker/ai_bloc.dart';
import 'package:user_app/user/presentation/bloc/doctor_bloc.dart';
import 'package:user_app/user/presentation/bloc/notification_bloc.dart';
import 'package:user_app/user/presentation/bloc/user_auth_bloc.dart';
import 'package:user_app/user/presentation/screens/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Stripe.publishableKey =
      "pk_test_51T1dEACJNploLjc4gnYUxL8vTkm6saBVhfERZtGQ8hFkQutRKNc7Os6Qx4janINEHIIEGkc4vIz48O6kFdzHJeDh00BSxl9j97";

  await Stripe.instance.applySettings();

await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);

final notificationRemoteDS = NotificationRemoteDatasource(
  FirebaseFirestore.instance,
  FirebaseAuth.instance,
);

final notificationRepo = NotificationRepositoryImpl(
  notificationRemoteDS,
);

// Create appointment repository
final appointmentRemoteDS = AppointmentRemoteDatasource(
  FirebaseFirestore.instance,
  FirebaseAuth.instance,
);

final appointmentRepo = AppointmentRepositoryImpl(
  appointmentRemoteDS,
);

// Configure notification service
NotificationService.configure(
  appointmentRepository: appointmentRepo,
);

// Initialize FCM
await NotificationService.initialize();

  final remoteDS = UserAuthRemoteDataSource();


  // AI Symptom Checker dependencies
final aiHttpClient = http.Client();

final aiRemoteDataSource = AiRemoteDataSource(
  client: aiHttpClient,
  authDataSource: remoteDS,
);

final aiRepository = AiRepositoryImpl(
  remoteDataSource: aiRemoteDataSource,
);

  final repo = UserAuthRepositoryImpl(remoteDS);
  final googleUsecase = GoogleSignInUseCase(repo);

  final doctorRepo = DoctorRepositoryImpl(FirebaseFirestore.instance);

  final getApprovedDoctors = GetApprovedDoctors(doctorRepo);

  final chatRemoteDS = ChatRemoteDatasource(FirebaseFirestore.instance);

  final chatRepo = ChatRepositoryImpl(chatRemoteDS);
  final sendMessage = SendMessage(chatRepo);

  final getMessages = GetMessages(chatRepo);
  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<SendMessage>.value(value: sendMessage),
        RepositoryProvider<GetMessages>.value(value: getMessages),
        RepositoryProvider<NotificationRepository>.value(value: notificationRepo,),
        RepositoryProvider<AiRepository>.value(value: aiRepository,),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => UserAuthBloc(
              loginUsecase: UserLogin(repo),
              signupUsecase: UserSignup(repo),
              googleSignInUsecase: googleUsecase,
            ),
          ),
          BlocProvider(create: (_) => DoctorBloc(getApprovedDoctors)),

          BlocProvider(
  create: (context) => NotificationBloc(
    context.read<NotificationRepository>(),
  ),
),

BlocProvider(
  create: (context) => AiBloc(
    repository: context.read<AiRepository>(),
  ),
),
        ],

        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      home: const Splash(),
      debugShowCheckedModeBanner: false);
  }
}
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:user_app/user/data/data_resources/chat_remote_datasource.dart';
// import 'package:user_app/user/data/data_resources/user_auth_remote_ds.dart';
// import 'package:user_app/user/data/respositories/chat_repository_impl.dart';
// import 'package:user_app/user/data/respositories/doctor_repository_impl.dart';
// import 'package:user_app/user/data/respositories/user_auth_repository_impl.dart';
// import 'package:user_app/user/domain/usecases/get_approved_doctors.dart';
// import 'package:user_app/user/domain/usecases/get_message.dart';
// import 'package:user_app/user/domain/usecases/google_signin_usercase.dart';
// import 'package:user_app/user/domain/usecases/send_message.dart';
// import 'package:user_app/user/domain/usecases/user_login.dart';
// import 'package:user_app/user/domain/usecases/user_signup.dart';
// import 'package:user_app/user/presentation/bloc/doctor_bloc.dart';
// import 'package:user_app/user/presentation/bloc/user_auth_bloc.dart';
// import 'package:user_app/user/presentation/screens/splash.dart';

// import 'firebase_options.dart';
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   final remoteDS = UserAuthRemoteDataSource();
//   final repo = UserAuthRepositoryImpl(remoteDS);
//   final googleUsecase = GoogleSignInUseCase(repo);

//   final doctorRepo = DoctorRepositoryImpl(
//     FirebaseFirestore.instance,
//   );

//   final getApprovedDoctors = GetApprovedDoctors(
//     doctorRepo,
//   );

//   final chatRemoteDS = ChatRemoteDatasource(
//   FirebaseFirestore.instance,
// );

// final chatRepo = ChatRepositoryImpl(chatRemoteDS);

// final sendMessage = SendMessage(chatRepo);
// final getMessages = GetMessages(chatRepo);

// runApp(
//   MultiRepositoryProvider(
//     providers: [
//       RepositoryProvider<SendMessage>.value(
//         value: sendMessage,
//       ),
//       RepositoryProvider<GetMessages>.value(
//         value: getMessages,
//       ),
//     ],
//     child: MultiBlocProvider(
//       providers: [
//         BlocProvider(
//           create: (_) => UserAuthBloc(
//             loginUsecase: UserLogin(repo),
//             signupUsecase: UserSignup(repo),
//             googleSignInUsecase: googleUsecase,
//           ),
//         ),
//         BlocProvider(
//           create: (_) => DoctorBloc(getApprovedDoctors),
//         ),
//       ],
//       child: const MyApp(),
//     ),
//   ),
// );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home:Splash(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
