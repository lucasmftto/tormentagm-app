import 'package:flutter/foundation.dart';
import '../../../../core/models/campaign.dart';
import '../../../../core/models/character.dart';

class PlayerCampaignProvider extends ChangeNotifier {
  final bool _isLoading = false;

  // Campaigns the player is participating in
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
      id: '3',
      name: 'A Queda dos Deuses',
      system: 'Tormenta20',
      status: 'ACTIVE',
      playerCount: 5,
      sessionCount: 3,
      lastSessionAt: DateTime(2024, 4, 18),
      createdAt: DateTime(2024, 3, 1),
    ),
  ];

  // Player's character indexed by campaignId
  final Map<String, Character> _characters = {
    '1': const Character(
      id: 'c1',
      campaignId: '1',
      playerName: 'Lucas',
      characterName: 'Thalindor',
      race: 'Elfo',
      characterClass: 'Mago',
      level: 5,
      currentHp: 28,
      maxHp: 35,
      currentMp: 18,
      maxMp: 30,
      strength: 8,
      dexterity: 14,
      constitution: 12,
      intelligence: 18,
      wisdom: 13,
      charisma: 10,
      armorClass: 13,
      alignment: 'Neutro e Bom',
    ),
    '3': const Character(
      id: 'c2',
      campaignId: '3',
      playerName: 'Lucas',
      characterName: 'Brynn Pedrapesada',
      race: 'Anão',
      characterClass: 'Guerreiro',
      level: 2,
      currentHp: 22,
      maxHp: 24,
      currentMp: 0,
      maxMp: 0,
      strength: 17,
      dexterity: 10,
      constitution: 16,
      intelligence: 9,
      wisdom: 11,
      charisma: 8,
      armorClass: 17,
      alignment: 'Leal e Bom',
    ),
  };

  bool get isLoading => _isLoading;
  List<Campaign> get campaigns => List.of(_campaigns);
  Character? characterForCampaign(String campaignId) => _characters[campaignId];
}
