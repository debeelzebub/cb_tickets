import 'package:cb_ticket/firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:cb_ticket/bloc/bloc/viewticket_bloc.dart';
import 'package:cb_ticket/bloc/loginbloc/bloc/login_bloc.dart';
import 'package:cb_ticket/bloc/myticketbloc/bloc/myticketbloc_bloc.dart';
import 'package:cb_ticket/bloc/raisedticketbloc/bloc/raise_bloc_bloc.dart';
import 'package:cb_ticket/splashscreen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';


 main()  async {
  WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform );
   await requestNotificationPermission();
  runApp(MyApp());
}

Future<void> requestNotificationPermission() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('User granted permission');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    print('User granted provisional permission');
  } else {
    print('User declined or has not accepted permission');
  }
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

 
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers:[
        BlocProvider(
          create: (context) => LoginBloc(),
        ),
        BlocProvider(create: (context)=>RaiseBlocBloc()),
        BlocProvider(create: (context)=>MyTicketRaiseBlocBloc()),
        BlocProvider(create: (context)=>ViewTicketRaiseBlocBloc())
      ],
      child: MaterialApp(
      title: 'Raise Ticket',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch:Colors.red,
        primaryIconTheme: IconThemeData(color: Color.fromARGB(255, 201, 36, 25)),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color.fromARGB(255, 201, 36, 25)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color.fromARGB(255, 201, 36, 25)),
          ),
        ),
        buttonTheme: ButtonThemeData(
          buttonColor: Color.fromARGB(255, 201, 36, 25)
        )
      ),
      home: MyWidget()
        
      ),
    );
  }
}
