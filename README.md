# Shortcut

Mini panel flottant macOS pour exécuter des raccourcis système quand le clavier ne les déclenche pas (utile sur Mac mini AWS via VNC).

## Boutons

| Bouton | Action |
| --- | --- |
| ← | Bureau précédent (`Ctrl + ←`) |
| ⛶ | Mission Control (`F3`) |
| → | Bureau suivant (`Ctrl + →`) |

## Fonctionnement

- `NSPanel` borderless niveau `.floating`, visible sur tous les Spaces
- Positionné automatiquement sur la même ligne que le Dock, à droite
- Boutons ←/→ : `NSAppleScript` envoie un `key code` via `System Events`
- Bouton Mission Control : ouvre `/System/Applications/Mission Control.app`
- App de type *agent* (`LSUIElement = YES`) : pas d'icône Dock
- Démarrage automatique via `SMAppService.mainApp.register()`

## Installation

1. Ouvrir `Shortcut.xcodeproj` dans Xcode
2. Run sur **My Mac** (Cmd + R)
3. Copier le `.app` dans `/Applications`
4. Premier lancement :
   - Accorder l'**Accessibilité** : Réglages Système → Confidentialité & Sécurité → Accessibilité
   - Accepter le popup **« Shortcut souhaite contrôler System Events »**
   - Activer le **login item** dans Réglages Système → Général → Éléments de connexion

## Pré-requis

- macOS 26.4 ou plus récent
- Au moins 2 bureaux (Spaces) créés via Mission Control
- Raccourcis Mission Control activés (Réglages → Clavier → Raccourcis clavier → Mission Control)

## Stack

Swift, SwiftUI, AppKit, ServiceManagement.
