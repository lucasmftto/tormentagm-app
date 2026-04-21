import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/models/campaign.dart';
import '../providers/campaign_provider.dart';

class CreateCampaignModal extends StatefulWidget {
  const CreateCampaignModal({super.key});

  @override
  State<CreateCampaignModal> createState() => _CreateCampaignModalState();
}

class _CreateCampaignModalState extends State<CreateCampaignModal> {
  final _nameController = TextEditingController();
  final _playerController = TextEditingController();
  String _selectedSystem = 'Tormenta20';
  final List<String> _players = [];

  static const _systems = [
    'Tormenta20',
    'D&D 5e',
    'Pathfinder 2e',
    'Call of Cthulhu',
    'Outro',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _playerController.dispose();
    super.dispose();
  }

  void _addPlayer() {
    final value = _playerController.text.trim();
    if (value.isEmpty || _players.contains(value)) return;
    setState(() => _players.add(value));
    _playerController.clear();
  }

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    context.read<CampaignProvider>().addCampaign(Campaign(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: name,
          system: _selectedSystem,
          status: 'ACTIVE',
          playerCount: _players.length,
          sessionCount: 0,
          createdAt: DateTime.now(),
        ));

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Nova campanha',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Nome da campanha',
              border: OutlineInputBorder(),
            ),
            textCapitalization: TextCapitalization.words,
            autofocus: true,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _selectedSystem,
            decoration: const InputDecoration(
              labelText: 'Sistema',
              border: OutlineInputBorder(),
            ),
            items: _systems
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
            onChanged: (v) => setState(() => _selectedSystem = v!),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _playerController,
            decoration: InputDecoration(
              labelText: 'Adicionar jogador (nome ou e-mail)',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: const Icon(Icons.person_add_outlined),
                onPressed: _addPlayer,
              ),
            ),
            onSubmitted: (_) => _addPlayer(),
          ),
          if (_players.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: _players
                  .map((p) => Chip(
                        label: Text(p),
                        onDeleted: () => setState(() => _players.remove(p)),
                        deleteIconColor: colorScheme.onSurfaceVariant,
                      ))
                  .toList(),
            ),
          ],
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancelar'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: _submit,
                  child: const Text('Criar campanha'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
