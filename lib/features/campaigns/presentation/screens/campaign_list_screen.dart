import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/campaign_provider.dart';
import '../widgets/campaign_card.dart';
import '../widgets/create_campaign_modal.dart';

class CampaignListScreen extends StatelessWidget {
  const CampaignListScreen({super.key});

  static const _filters = ['Todas', 'Ativas', 'Pausadas', 'Tormenta20'];

  void _openCreateModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<CampaignProvider>(),
        child: const CreateCampaignModal(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<CampaignProvider>(
          builder: (context, provider, _) => CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _Header(provider: provider)),
              SliverToBoxAdapter(child: _FilterRow(provider: provider)),
              if (provider.isLoading)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (provider.campaigns.isEmpty)
                const SliverFillRemaining(child: _EmptyState())
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => CampaignCard(
                      campaign: provider.campaigns[index],
                      onTap: () {/* navigate to CampaignDetailScreen */},
                    ),
                    childCount: provider.campaigns.length,
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 88)),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openCreateModal(context),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: const _BottomNav(),
    );
  }
}

class _Header extends StatelessWidget {
  final CampaignProvider provider;
  const _Header({required this.provider});

  @override
  Widget build(BuildContext context) {
    final count = provider.totalCampaigns;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bem-vindo, Mestre',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '$count campanha${count != 1 ? 's' : ''}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  final CampaignProvider provider;
  const _FilterRow({required this.provider});

  static const _filters = CampaignListScreen._filters;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _filters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = _filters[index];
          return FilterChip(
            label: Text(filter),
            selected: provider.activeFilter == filter,
            onSelected: (_) => provider.setFilter(filter),
            showCheckmark: false,
          );
        },
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 52,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          const SizedBox(height: 12),
          Text(
            'Nenhuma campanha encontrada',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav();

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.castle_outlined),
          selectedIcon: Icon(Icons.castle),
          label: 'Campanhas',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Perfil',
        ),
        NavigationDestination(
          icon: Icon(Icons.help_outline),
          selectedIcon: Icon(Icons.help),
          label: 'Ajuda',
        ),
      ],
      onDestinationSelected: (_) {},
    );
  }
}
