import 'package:flutter/foundation.dart';
import '../../../../core/models/campaign.dart';

class CampaignProvider extends ChangeNotifier {
  String _activeFilter = 'Todas';
  final bool _isLoading = false;

  final List<Campaign> _campaigns = [
    Campaign(
      id: '1',
      name: 'A Maldição de Arton',
      system: 'Tormenta20',
      status: 'ACTIVE',
      playerCount: 4,
      sessionCount: 8,
      lastSessionAt: DateTime(2024, 4, 15),
      createdAt: DateTime(2024, 1, 10),
    ),
    Campaign(
      id: '2',
      name: 'Os Dragões do Norte',
      system: 'D&D 5e',
      status: 'PAUSED',
      playerCount: 3,
      sessionCount: 12,
      lastSessionAt: DateTime(2024, 2, 20),
      createdAt: DateTime(2023, 9, 5),
    ),
    Campaign(
      id: '3',
      name: 'A Queda dos Deuses',
      system: 'Tormenta20',
      status: 'ACTIVE',
      playerCount: 5,
      sessionCount: 3,
      lastSessionAt: DateTime(2024, 4, 18),
      createdAt: DateTime(2024, 3, 1),
    ),
    Campaign(
      id: '4',
      name: 'Ruínas de Valdoria',
      system: 'Pathfinder 2e',
      status: 'FINISHED',
      playerCount: 4,
      sessionCount: 20,
      lastSessionAt: DateTime(2023, 12, 30),
      createdAt: DateTime(2023, 5, 15),
    ),
  ];

  String get activeFilter => _activeFilter;
  bool get isLoading => _isLoading;
  int get totalCampaigns => _campaigns.length;

  List<Campaign> get campaigns => switch (_activeFilter) {
        'Ativas' => _campaigns.where((c) => c.status == 'ACTIVE').toList(),
        'Pausadas' => _campaigns.where((c) => c.status == 'PAUSED').toList(),
        'Tormenta20' => _campaigns.where((c) => c.system == 'Tormenta20').toList(),
        _ => List.of(_campaigns),
      };

  void setFilter(String filter) {
    if (_activeFilter == filter) return;
    _activeFilter = filter;
    notifyListeners();
  }

  void addCampaign(Campaign campaign) {
    _campaigns.add(campaign);
    notifyListeners();
  }
}
