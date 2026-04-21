# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

TormentaGM is a Flutter mobile app for tabletop RPG Game Masters playing Tormenta20 (cenário Arton).
The GM can manage campaigns, view and edit character sheets, write session notes, and access files (PDFs, maps).
Players can also log in to view their own character sheet.

## Commands

```bash
flutter pub get          # Install dependencies
flutter run              # Run on connected device/emulator
flutter test             # Run all tests
flutter test test/path/to/test.dart  # Run a single test file
flutter analyze          # Lint / static analysis
dart format lib/         # Format code
flutter build apk        # Build Android
flutter build ios        # Build iOS
flutter build macos      # Build macOS
flutter clean            # Clean build artifacts
```

## Architecture

Feature-based clean architecture under `lib/`:

- `core/` — cross-feature concerns: API client (Dio), auth logic (JWT via flutter_secure_storage), and shared data models
- `features/` — one directory per domain feature (`campaigns`, `characters`, `notes`, `files`); each should follow the pattern: `data/` (repositories/datasources), `domain/` (entities/use_cases), `presentation/` (screens/widgets/providers)
- `shared/widgets/` — reusable UI components used across features
- `main.dart` — app entry point; sets up `MaterialApp` with the purple seed color (`0xFF534AB7`)

## Key dependencies

| Package | Purpose |
|---|---|
| `provider` | State management |
| `go_router` | Declarative navigation |
| `dio` | HTTP client for backend API calls |
| `flutter_secure_storage` | Secure JWT token storage |


## Backend API

- Java Spring Boot 3 — separate repository `tormentagm-api`
- Authentication: JWT (Bearer token in Authorization header)
- Base URL (dev): `http://10.0.2.2:8080` (Android emulator localhost)
- Base URL (prod): TBD

### User roles
- `ROLE_GM` — full access: all campaigns, all character sheets, notes, files
- `ROLE_PLAYER` — restricted: can only view their own character sheet

### Main endpoints

| Method | Route | Description |
|--------|-------|-------------|
| `POST` | `/auth/login` | Authenticate, returns JWT |
| `GET` | `/campaigns` | List GM's campaigns |
| `POST` | `/campaigns` | Create new campaign |
| `GET` | `/campaigns/{id}` | Campaign detail |
| `PATCH` | `/campaigns/{id}/status` | Change status (ACTIVE/PAUSED/FINISHED) |
| `DELETE` | `/campaigns/{id}` | Soft delete campaign |
| `GET` | `/campaigns/{id}/characters` | List all characters in a campaign |
| `GET` | `/characters/{id}` | Character sheet detail |
| `PATCH` | `/characters/{id}` | Update character (HP, attributes, etc.) |
| `GET` | `/campaigns/{id}/notes` | List session notes |
| `POST` | `/campaigns/{id}/notes` | Create note |
| `GET` | `/campaigns/{id}/files` | List uploaded files |
| `POST` | `/campaigns/{id}/files` | Upload file (PDF, image) |

## Data models

### Campaign
```dart
class Campaign {
  String id;           // UUID
  String name;
  String system;       // "Tormenta20", "D&D 5e", etc.
  String status;       // "ACTIVE", "PAUSED", "FINISHED"
  int playerCount;
  int sessionCount;
  DateTime? lastSessionAt;
  DateTime createdAt;
}
```

### Character (ficha Tormenta20)
```dart
class Character {
  String id;
  String campaignId;
  String playerName;
  String characterName;
  String race;         // Humano, Elfo, Anão, etc.
  String characterClass; // Guerreiro, Mago, Ladino, etc.
  int level;
  int currentHp;
  int maxHp;
  int currentMp;
  int maxMp;
  int strength;
  int dexterity;
  int constitution;
  int intelligence;
  int wisdom;
  int charisma;
  int armorClass;
  String alignment;
  String? notes;
}
```

### Note
```dart
class Note {
  String id;
  String campaignId;
  String content;
  int sessionNumber;
  DateTime createdAt;
}
```

### File
```dart
class AppFile {
  String id;
  String campaignId;
  String name;
  String type;   // "MAP", "PDF", "IMAGE"
  String url;
  int sizeBytes;
  DateTime uploadedAt;
}
```

## UI Design

- Primary color: `Color(0xFF534AB7)` (purple)
- Material 3 design system
- Bottom navigation bar with tabs: Campanhas / Perfil / Ajuda

### Screens

#### CampaignListScreen (tela inicial do GM)
- Header: "Bem-vindo, Mestre" + campaign count
- Filter pills: Todas / Ativas / Pausadas / Tormenta20
- Campaign cards showing: name, system, status badge, player count, session count, last session date, progress bar
- FAB (+) opens CreateCampaignModal
- Tap on card navigates to CampaignDetailScreen

#### CreateCampaignModal (bottom sheet)
- Fields: name (text), system (dropdown), players (email/name chips with Enter to add)
- Buttons: Cancelar / Criar campanha
- On submit: POST /campaigns

#### CampaignDetailScreen
- Shows all campaign info
- Bottom tabs: Fichas / Notas / Arquivos / NPCs

#### CharacterListScreen
- Cards for each player character
- Shows: name, race, class, level, current HP / max HP, HP bar (green→red based on %), status (Online/Offline)
- GM can tap to open CharacterDetailScreen and edit

#### CharacterDetailScreen
- Full Tormenta20 character sheet
- Editable fields: HP, MP, conditions
- Read-only: attributes, skills, powers (player manages these)

#### NotesScreen
- Notes grouped by session number
- Each note: content + timestamp
- FAB to add quick note
- Purple left border accent on notes

#### FilesScreen
- Sections: Mapas / Regras e referências
- File rows: icon (green for images, coral for PDFs) + name + size + date
- FAB to upload new file

#### NPCScreen
- List of NPCs and monsters per campaign
- Badges: Boss / Próximo / Aliado
- Tap to view full NPC sheet

## Package info

- Package name: `br.com.tormentagm`
- Bundle ID (iOS): `br.com.tormentagm`
- Flutter: stable channel 3.41.x
- Target platforms: Android, iOS

## Current state

### Implementado

| Arquivo | Descrição |
|---|---|
| `lib/core/models/campaign.dart` | Model `Campaign` com `fromJson`/`toJson` |
| `lib/core/models/character.dart` | Model `Character` com `fromJson` e `copyWith` |
| `lib/features/campaigns/presentation/providers/campaign_provider.dart` | `CampaignProvider` — campanhas do GM, filtro reativo e `addCampaign` |
| `lib/features/campaigns/presentation/providers/player_campaign_provider.dart` | `PlayerCampaignProvider` — campanhas do jogador + `characterForCampaign(id)` |
| `lib/features/campaigns/presentation/screens/campaign_list_screen.dart` | Tela inicial do GM — lista, filter pills, FAB |
| `lib/features/campaigns/presentation/screens/player_campaign_list_screen.dart` | Tela inicial do Jogador — lista campanhas com card do personagem e HP |
| `lib/features/campaigns/presentation/screens/player_campaign_detail_screen.dart` | Detalhe da campanha do Jogador — tiles de Personagem / Arquivos / Notas |
| `lib/features/campaigns/presentation/widgets/campaign_card.dart` | `CampaignCard` (GM) — badge de status, info chips, barra de progresso |
| `lib/features/campaigns/presentation/widgets/create_campaign_modal.dart` | `CreateCampaignModal` — bottom sheet com nome, sistema e chips de jogadores |
| `lib/main.dart` | `MultiProvider` + `CampaignListScreen` como home (GM) |

### Pendente

- Integração real com a API (substituir dados mock nos providers por chamadas Dio)
- `main.dart` aponta para a tela do GM (`CampaignListScreen`); quando auth estiver pronto, rotear por role (`ROLE_GM` → GM, `ROLE_PLAYER` → player)
- `onTap` do `CampaignCard` (GM) ainda sem destino (`CampaignDetailScreen` não implementada)
- Tiles de Arquivos e Notas no `PlayerCampaignDetailScreen` mostram snackbar stub
- Tela do personagem (`CharacterDetailScreen`) não implementada
- Tabs Perfil e Ajuda da `NavigationBar` sem destino
- `test/widget_test.dart` desatualizado
- Diretórios `features/characters`, `features/notes`, `features/files` e `core/api`, `core/auth` ainda vazios

### Convenções estabelecidas

- Provider recebido via `ChangeNotifierProvider.value` dentro de `showModalBottomSheet` e `Navigator.push` para preservar o contexto correto
- Dados mock ficam no próprio provider até a integração com a API
- Barra de progresso usa `sessionCount / 20` como referência (ajustar quando houver campo de sessões totais)
- HP colorido: verde > 50%, laranja > 25%, vermelho ≤ 25%