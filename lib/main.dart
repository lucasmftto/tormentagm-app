import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/campaigns/presentation/providers/campaign_provider.dart';
import 'features/campaigns/presentation/providers/player_campaign_provider.dart';
import 'features/campaigns/presentation/screens/campaign_list_screen.dart';
import 'features/campaigns/presentation/screens/player_campaign_list_screen.dart';

void main() {
  runApp(const TormentaGMApp());
}

class TormentaGMApp extends StatelessWidget {
  const TormentaGMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CampaignProvider()),
        ChangeNotifierProvider(create: (_) => PlayerCampaignProvider()),
      ],
      child: MaterialApp(
        title: 'TormentaGM',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF534AB7),
          ),
          useMaterial3: true,
        ),
        home: const _RolePickerScreen(),
      ),
    );
  }
}

/// Tela temporária para alternar entre GM e Jogador enquanto o auth não está implementado.
class _RolePickerScreen extends StatelessWidget {
  const _RolePickerScreen();

  void _enter(BuildContext context, Widget screen) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.castle, size: 64, color: colorScheme.primary),
              const SizedBox(height: 16),
              Text(
                'TormentaGM',
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Entrar como:',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 40),
              FilledButton.icon(
                onPressed: () => _enter(context, const CampaignListScreen()),
                icon: const Icon(Icons.shield_outlined),
                label: const Text('Mestre'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () =>
                    _enter(context, const PlayerCampaignListScreen()),
                icon: const Icon(Icons.person_outline),
                label: const Text('Jogador'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
