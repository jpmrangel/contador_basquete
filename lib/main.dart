import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(const BasqueteApp());
}

class BasqueteApp extends StatelessWidget {
  const BasqueteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador de Basquete',
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const PlacarScreen(),
    );
  }
}

class PlacarScreen extends StatefulWidget {
  const PlacarScreen({super.key});

  @override
  State<PlacarScreen> createState() => _PlacarScreenState();
}

class _PlacarScreenState extends State<PlacarScreen> {
  int placarTime1 = 0;
  int placarTime2 = 0;
  int? ultimoTimePontuou;
  int? ultimosPontos;

  void adicionarPontos(int time, int pontos) {
    setState(() {
      if (time == 1) {
        placarTime1 += pontos;
      } else {
        placarTime2 += pontos;
      }
      ultimoTimePontuou = time;
      ultimosPontos = pontos;
    });
  }

  void desfazerLance() {
    if (ultimoTimePontuou == null || ultimosPontos == null) return;
    
    setState(() {
      if (ultimoTimePontuou == 1) {
        placarTime1 -= ultimosPontos!;
      } else {
        placarTime2 -= ultimosPontos!;
      }
      ultimoTimePontuou = null;
      ultimosPontos = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/basketball-ball.png', width: 100, height: 100),
          const SizedBox(height: 30),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text(l10n.teamOne, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('$placarTime1', style: const TextStyle(fontSize: 60)),
                  ElevatedButton(
                    onPressed: () => adicionarPontos(1, 1),
                    child: Text(l10n.freeThrow),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => adicionarPontos(1, 2),
                    child: Text(l10n.twoPoints),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => adicionarPontos(1, 3),
                    child: Text(l10n.threePoints),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(l10n.teamTwo, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('$placarTime2', style: const TextStyle(fontSize: 60)),
                  ElevatedButton(
                    onPressed: () => adicionarPontos(2, 1),
                    child: Text(l10n.freeThrow),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => adicionarPontos(2, 2),
                    child: Text(l10n.twoPoints),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => adicionarPontos(2, 3),
                    child: Text(l10n.threePoints),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 50),
          ElevatedButton(
            onPressed: ultimoTimePontuou == null ? null : desfazerLance,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            ),
            child: Text(l10n.undo, style: const TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}