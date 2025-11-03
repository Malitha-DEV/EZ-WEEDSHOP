# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-11-02

### Added
- Initial release of EZ WeedShop
- Weed shop system with NPC vendors
- Weed picking system with multiple field locations
- Plant cooldown system to prevent farming
- Complete crafting system with multiple recipes:
  - Dry wet weed
  - Package weed bags
  - Roll joints
  - Create weed bricks
  - Fill vape cartridges
- Player-to-player and NPC selling system
- Selling zones with configurable areas
- Police alert system with chance-based triggers
- Consumable items system:
  - Joints with smoking animation
  - Bongs with usage animation
  - Vape pens with effects
- Drug effects system:
  - Screen effects
  - Walk style changes
  - Health regeneration
  - Armor regeneration
  - Stress relief (if stress system present)
- Multi-framework support:
  - QB-Core
  - QBox (qbx_core)
  - ESX
- Multi-inventory support:
  - ox_inventory
  - qb-inventory
  - ps-inventory
- Target system support:
  - ox_target
  - qb-target
  - Fallback zone system
- Police dispatch integration:
  - ps-dispatch
  - cd_dispatch
  - Basic fallback system
- Comprehensive configuration system
- Bridge system for framework compatibility
- Full documentation and installation guide
- Item definitions for all cannabis products
- Blip and map marker system
- NPC ped spawning for shops and processing
- Debug mode for development

### Features
- 12 unique cannabis-related items
- 5 crafting recipes
- Multiple shop locations (configurable)
- Multiple weed field locations (configurable)
- Selling zones with radius detection
- Configurable prices and amounts
- Configurable cooldowns
- Configurable police requirements
- Configurable effect durations
- Export functions for integration with other scripts
- Full locale/translation support ready
- Command system (/sellweed, /usejoint, etc.)

### Security
- Server-side validation for all transactions
- Item existence checks
- Money validation
- Cooldown enforcement
- Zone validation for selling

### Performance
- Optimized zone checking
- Efficient ped spawning
- Proper resource cleanup on stop
- Minimal client-side loops
- Server-side cooldown cleanup

---

## [Unreleased]

### Planned Features
- Statistics tracking system
- Leaderboards
- XP/leveling system
- Quality variations for weed
- More crafting recipes
- Gang/organization territory system
- Mobile app for weed shop
- Custom HUD for drug effects
- More item variety
- Seasonal events
- Black market dealer
