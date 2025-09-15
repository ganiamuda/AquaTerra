# 🌊 AquaTerra - Deep Ocean Mining Colony DeFi Ecosystem

An innovative underwater-themed DeFi ecosystem built on the Stacks blockchain, featuring coral reef cultivation, pearl harvesting, deep-sea mining, and maritime governance through a decentralized autonomous organization (DAO).

## 🐠 Overview

AquaTerra transforms traditional DeFi mechanics into an immersive oceanic experience where users become deep-sea mariners, cultivating coral reefs, harvesting pearls, and participating in maritime governance. The protocol combines yield farming, staking, and DAO governance with unique underwater mechanics including depth zones, pressure resistance, and tidal cycles.

## 🏗️ Architecture

### Core Components

- **PEARL-ESSENCE Token**: Native fungible token representing the ecosystem's currency
- **Coral Reef Cultivation**: Staking mechanism with protective barriers and bio-luminescence rewards  
- **Maritime Council**: DAO governance system for voyage charters and ecosystem decisions
- **Depth Zone System**: Multi-tier depth levels with varying pressure multipliers
- **Tidal Cycles**: Time-locked harvesting periods simulating ocean tides
- **Emergency Protocols**: Kraken threat system for emergency contract controls

## 🌊 Key Features

### 🪸 Coral Reef Cultivation
- **Reef Staking**: Stake STX tokens to cultivate coral reefs of varying sizes
- **Protective Barriers**: Enhanced staking with extended protection periods
- **Bio-luminescence Rewards**: Earn rewards based on reef size, depth, and pressure resistance
- **Depth Tiers**: Three underwater zones with increasing rewards and requirements

### 🏊‍♂️ Mariner System
- **Diving Mastery**: Track user experience and ocean affinity
- **Fleet Command**: Governance voting power based on accumulated experience
- **Pressure Resistance**: Environmental adaptation affecting reward calculations
- **Pearl Vaults**: Personal treasure storage and management

### ⚓ Maritime Council (DAO)
- **Voyage Charters**: Community proposals for ecosystem changes
- **Fleet Admiral Privileges**: Proposal creation requires minimum fleet command
- **Crew Voting**: Weighted voting based on maritime experience
- **Expedition Management**: Time-bound proposal lifecycles

### 🌀 Tidal Mechanics
- **24-Hour Cycles**: Real-world tidal simulation using block heights
- **Dive Locking**: Prevent premature withdrawals during active cycles
- **Harvest Windows**: Strategic timing for optimal pearl collection

## 🚀 Getting Started

### Prerequisites
- Stacks wallet (Hiro Wallet, Xverse, etc.)
- STX tokens for reef cultivation
- Understanding of Clarity smart contracts

### Initial Setup

1. **Ocean Awakening**: Deploy and initialize the contract
```clarity
(contract-call? .aquaterra awaken-ocean-depths)
```

2. **Begin Your Maritime Journey**: Start with shallow water reef cultivation
```clarity
(contract-call? .aquaterra cultivate-coral-reef u1000000 u4320)
```

3. **Develop Your Mariner Profile**: Accumulate experience through reef cultivation and governance participation

## 📖 Function Reference

### 🌊 Core Ocean Functions

#### `awaken-ocean-depths`
Initializes the three depth zones with their respective pressure multipliers and ocean currents.

**Parameters**: None  
**Access**: Ocean Commander only  
**Returns**: `(response bool uint)`

#### `cultivate-coral-reef`
Stake STX tokens to create a coral reef with optional protective barriers.

**Parameters**:
- `reef-size` (uint): Amount of STX to stake (minimum 1,000,000 μSTX)
- `protection-duration` (uint): Barrier duration in blocks

**Access**: Public  
**Returns**: `(response bool uint)`

#### `begin-tidal-dive`
Initiate a tidal harvesting cycle for your coral reef.

**Parameters**:
- `depth` (uint): Diving depth level

**Access**: Reef owners only  
**Returns**: `(response bool uint)`

#### `complete-pearl-harvest`
Complete the harvesting process after the tidal cycle ends (24 hours).

**Parameters**: None  
**Access**: Active divers only  
**Returns**: `(response bool uint)`

### ⚓ Maritime Council Functions

#### `create-voyage-charter`
Propose new ecosystem changes or initiatives.

**Parameters**:
- `voyage-charter` (string-utf8 256): Proposal description
- `voyage-moons` (uint): Proposal duration in blocks

**Access**: Fleet Admirals (≥1M fleet command)  
**Returns**: `(response uint uint)`

#### `cast-crew-vote`
Vote on active voyage charter proposals.

**Parameters**:
- `proposal-id` (uint): Target proposal identifier
- `support-voyage` (bool): Vote direction

**Access**: Mariners with profiles  
**Returns**: `(response bool uint)`

### 🚨 Emergency Functions

#### `summon-kraken-threat` / `banish-kraken-threat`
Emergency controls to halt/resume reef cultivation during system maintenance.

**Access**: Ocean Commander only  
**Returns**: `(response bool uint)`

## 🏊‍♂️ Depth Zone System

| Zone | Depth Requirement | Pressure Multiplier | Ocean Currents | Description |
|------|-------------------|---------------------|----------------|-------------|
| **Shallow Waters** | 1M+ μSTX | 1.0x | 1/10 active | Safe cultivation zone |
| **Mid Depths** | 5M+ μSTX | 1.5x | 3/10 active | Enhanced rewards |
| **Abyssal Zone** | 10M+ μSTX | 2.0x | 5/10 active | Maximum yield potential |

## 🛡️ Protective Barriers

Enhance your reef cultivation with protective barriers:

- **Basic Barriers** (0-4,319 blocks): 1.0x pressure multiplier
- **Sacred Barriers** (4,320-8,639 blocks): 1.25x pressure multiplier  
- **Ancient Barriers** (8,640+ blocks): 1.5x pressure multiplier

## ⏰ Tidal Cycles

The ecosystem operates on 24-hour tidal cycles (1,440 blocks):
1. **Cultivation Phase**: Stake STX in coral reefs
2. **Diving Phase**: Initiate tidal dive (locks reef for 24 hours)
3. **Harvesting Phase**: Complete harvest after cycle completion
4. **Surface Phase**: Receive rewards and reclaim principal

## 🎯 Reward Calculation

Bio-luminescence rewards are calculated using:
```
rewards = (reef_size × base_rate × pressure_resistance × blocks) ÷ 14,400,000
```

Where:
- `base_rate`: 5% (500 basis points)
- `pressure_resistance`: Based on depth tier and barriers
- `blocks`: Duration of cultivation period

## 🚨 Error Codes

| Code | Error | Description |
|------|-------|-------------|
| 4000 | `ERR-NOT-COMMANDER` | Insufficient permissions |
| 4001 | `ERR-INVALID-REEF` | Reef not found or invalid |
| 4002 | `ERR-INVALID-DEPTH-LEVEL` | Depth requirements not met |
| 4003 | `ERR-INSUFFICIENT-CURRENT` | Inadequate ocean currents |
| 4004 | `ERR-DIVE-LOCKED` | Tidal cycle in progress |
| 4005 | `ERR-NO-CORAL` | No active coral reef |
| 4006 | `ERR-SURFACE-BREACH` | Minimum cultivation not met |
| 4007 | `ERR-KRAKEN-ATTACK` | Emergency mode active |

## 🔒 Security Considerations

- **Kraken Threat System**: Emergency pause mechanism for critical security issues
- **Time Locks**: Mandatory 24-hour commitment prevents flash loan attacks
- **Minimum Stakes**: Prevents spam and ensures serious participation
- **Depth Requirements**: Progressive difficulty prevents system gaming

## 🌐 Governance

The Maritime Council operates as a weighted DAO where:
- Voting power scales with accumulated fleet command
- Proposals require minimum admiral status (1M fleet command)
- Time-bounded voting periods prevent stale proposals
- Community-driven ecosystem evolution

## 🛠️ Development

### Local Testing
```bash
clarinet test
clarinet check
clarinet console
```

### Deployment
```bash
clarinet deploy --testnet
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request
