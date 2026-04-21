import 'package:flutter/material.dart';
import '../../../../core/models/campaign.dart';
import '../../../../core/models/character.dart';

class PlayerCampaignDetailScreen extends StatelessWidget {
  final Campaign campaign;
  final Character? character;

  const PlayerCampaignDetailScreen({
    super.key,
    required this.campaign,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(campaign.name),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CampaignInfoHeader(campaign: campaign),
          const SizedBox(height: 24),
          if (character != null) ...[
            _ActionTile(
              icon: Icons.person,
              iconColor: Theme.of(context).colorScheme.primary,
              title: 'Meu Personagem',
              subtitle:
                  '${character!.characterName} · ${character!.race} ${character!.characterClass} Nv.${character!.level}',
              trailing: _HpBadge(character: character!),
              onTap: () => _showStub(context, 'Ficha do personagem'),
            ),
            const SizedBox(height: 12),
          ],
          _ActionTile(
            icon: Icons.folder_outlined,
            iconColor: const Color(0xFF388E3C),
            title: 'Arquivos',
            subtitle: 'Mapas e documentos compartilhados pelo Mestre',
            onTap: () => _showStub(context, 'Arquivos'),
          ),
          const SizedBox(height: 12),
          _ActionTile(
            icon: Icons.notes_outlined,
            iconColor: const Color(0xFF7B1FA2),
            title: 'Notas',
            subtitle: 'Anotações de sessão disponíveis para você',
            onTap: () => _showStub(context, 'Notas'),
          ),
        ],
      ),
    );
  }

  void _showStub(BuildContext context, String section) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$section — em desenvolvimento'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class _CampaignInfoHeader extends StatelessWidget {
  final Campaign campaign;
  const _CampaignInfoHeader({required this.campaign});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colorScheme.primaryContainer,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.castle, color: colorScheme.primary, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  campaign.system,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  '${campaign.playerCount} jogadores · ${campaign.sessionCount} sessões',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              trailing ??
                  Icon(
                    Icons.chevron_right,
                    color: colorScheme.onSurfaceVariant,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HpBadge extends StatelessWidget {
  final Character character;
  const _HpBadge({required this.character});

  @override
  Widget build(BuildContext context) {
    final ratio = character.currentHp / character.maxHp;
    final color = ratio > 0.5
        ? const Color(0xFF2E7D32)
        : ratio > 0.25
            ? const Color(0xFFE65100)
            : const Color(0xFFC62828);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'HP',
          style: TextStyle(
            fontSize: 10,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          '${character.currentHp}/${character.maxHp}',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
