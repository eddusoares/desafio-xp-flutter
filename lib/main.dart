import 'package:desafio_xp/cubit/coin_cubit.dart';
import 'package:desafio_xp/pages/coins_page.dart';
import 'package:desafio_xp/services/coin_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coin Tarcker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: BlocProvider(
        create: (_) => CoinCubit(CoinService())..fetchCoins(),
        child: const CoinsPage(),
      ),
    );
  }
}
