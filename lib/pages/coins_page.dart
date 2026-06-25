import 'package:desafio_xp/cubit/coin_cubit.dart';
import 'package:desafio_xp/cubit/coin_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoinsPage extends StatelessWidget {
  const CoinsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Coins Tracker')),
      body: BlocBuilder<CoinCubit, CoinState>(
        builder: (context, state) {
          if (state is CoinLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CoinFailure) {
            return Center(child: Text(state.message));
          }

          if (state is CoinSuccess) {
            return ListView.builder(
              itemCount: state.coins.length,
              itemBuilder: (context, index) {
                final coin = state.coins[index];
                final isPositive = coin.percentChange24h >= 0;
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(
                      coin.symbol.substring(0, 1),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  title: Text(coin.name),
                  subtitle: Text(coin.symbol),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${coin.price.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${isPositive ? '+' : ''}${coin.percentChange24h.toStringAsFixed(2)}%',
                        style: TextStyle(
                          color: isPositive ? Colors.green : Colors.red,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
