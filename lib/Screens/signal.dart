import 'package:flutter/material.dart';
import 'Signals/stocks_page.dart';
import 'Signals/forex_page.dart';
import 'Signals/crypto_page.dart';

class SignalsPage extends StatelessWidget {
  const SignalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Signals",
            style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
          ),
          backgroundColor: Color(0xFF1A2238),
          bottom: const TabBar(
            indicatorColor: Colors.blueAccent,
            labelColor: Colors.blueAccent,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: "Stocks"),
              Tab(text: "Forex"),
              Tab(text: "Crypto"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            StocksPage(),
            ForexPage(),
            CryptoPage(),
          ],
        ),
      ),
    );
  }
}
