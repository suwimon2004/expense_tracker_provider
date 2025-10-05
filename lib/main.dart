import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/add_edit_screen.dart';
import 'screens/transaction_list_screen.dart';
import 'providers/transaction_provider.dart';
import 'screens/add_update_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => TransactionProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      initialRoute: '/',
      routes: {
        '/': (context) => const TransactionListScreen(), // หน้าแรก
        AddEditScreen.routeName: (context) => const AddEditScreen(),
        AddUpdateScreen.routeName: (context) => const AddUpdateScreen(),
      },
    );
  }
}