# Scathacha (スカサハ) Ver1.00a

## Introduction

**Scathacha** is a Mugen character based on the Fate/Grand Order interpretation of Scáthach (Scathach), the Celtic warrior queen and trainer of the hero Cú Chulainn. The character wields dual spears and features a variety of lance-based attacks, special moves, and super moves.

## Original Creator & Credits

- **Author:** reddosukato and AnT★R_M (AnTor_M)
- **Version:** 1.00a
- **Release Date:** June 6, 2017
- **Mugen Version:** 04,14,2002

### Character Storyline

In Fate/Grand Order, Scáthach is a Lancer-class Servant who rules the Land of Shadows (影の国). She is the legendary teacher of Cú Chulainn and possesses immortality through her mastery of combat. The character in this Mugen adaptation captures her spear-wielding combat style with techniques such as Gáe Bolg Alternative (貫心槍), Meteor Fall (流星殒落), and Gate of Skye (槍雨).

### Credits

- **三台目氏 (Mitsudaiki):** Provided voice and sound effects for Scathacha

---

## Recommended Mugen.cfg Settings

For proper display and effects, the following minimum settings are recommended:

```
ExplodMax = 512
HelperMax = 56
PlayerProjectileMax = 512
WavChannels = 16
```

---

## System Architecture

### Fight Mode Overview

The character uses a **palette-based power level system** (Var(40)). Each palette (1P–12P) corresponds to a different power tier:

| Palette | Power | Description |
|---------|-------|-------------|
| 1–3P | 凶上位 (Ogre Upper) | Basic mode |
| 4–6P | 台パン～狂下位 (Machine-breaker~狂 Lower) | Improved performance, slight invincibility |
| 7–9P | 狂中位 (狂 Mid) | Long-distance movement, partial unlocks |
| 10–11P | 狂中位中後半 (狂 Mid-Late) | Evasion-focused, bare reversal options |
| 12P | 狂上位 (狂 Upper) | Resistance buffs, enhanced Noble Phantasm |

### Key Variables (FVar)

- **FVar(3):** One-hit gauge acquisition rate
- **FVar(10):** Attack power multiplier
- **FVar(11):** Super move attack power multiplier
- **FVar(13):** Gauge recovery rate
- **FVar(14):** Gauge machine (auto power gain)
- **FVar(16):** Tenacity (0–3, higher = harder to knockdown)
- **Var(40):** Mode (0–6, affects move availability)
- **Var(48):** Invincibility level (0–3)

### State File Structure

| File | Purpose |
|------|---------|
| `Scathacha_Common.st` | Common states (walk, crouch, stand, jump, turn) |
| `Scathacha_-2.st` | Palette-specific settings |
| `Scathacha_2.st` | Super moves, special states |
| `Scathacha_No.st` | Basic attacks (stand, crouch, air normals) |
| `Scathacha_AI.st` | AI behavior |
| `Scathacha_IN.st` | Intro, victory, defeat, time-over |
| `Scathacha_Enemy.st` | Enemy-specific logic |
| `Scathacha_UI.st` | UI-related states |
| `Scathacha_Nu.st` | Additional states |

### Skill & Animation Architecture

#### Normal Attacks

| State | Command | Description |
|-------|---------|-------------|
| 200 | A | Standing light |
| 210 | 6A | Forward kick |
| 230 | B | Horizontal sweep |
| 260 | 6B | Spinning spear |
| 400 | 2A | Low kick |
| 410 | 2B | Crouch sweep |
| 420 | 236A | Rising kick |

#### Special Moves

| State | Command | Description |
|-------|---------|-------------|
| 700 | 22Y | Parry/counter |
| 750/760 | G6Y/G4Y | Guard escape / reflect |
| 790 | 22Y (hit) | Hit escape (costs 1 bar) |
| 720/721 | 236X/214X | Ground dash (7P+) |

#### Special Moves (continued)

| State | Command | Description |
|-------|---------|-------------|
| 1250 | 22C | Multi-spear summon |
| 1200 | 214A | Low spear throw |
| 1210 | 214B | High spear throw |
| 1100 | 236B/C | Continuous thrust / strong thrust |
| 240 | 236B (from 1110) | Double thrust + sweep |
| 270 | 236C | Big slash (1 bar) |

#### Super Moves

| State | Command | Description |
|-------|---------|-------------|
| 3100 | 236Z (air) | Meteor Fall |
| 3115 | 236Z (ground) | Meteor from ground |
| 3200 | 22Z | 迴天槍舞 (2 bars) |
| 3300 | 214Z | 槍雨 (3 bars) |
| 3400 | 236Y | 貫心 (7P+, 1 bar) |
| 3500 | 214Y | 大迴旋 (10P+, 1 bar) |
| 4000 | S | One-hit (yellow gauge) |
| 4100 | 22S | Full-screen (12P, 5 bars) |

### Animation Counterparties

- **AIR file:** `Dat/Scathacha.air` — animation definitions
- **SFF:** `Dat/Scathacha.sff` — sprite data
- **SND:** `Dat/Scathacha.snd` — sound mapping
- **ACT:** `Act/Scathacha_act01.act`–`Scathacha_act12.act` — 12 palettes

---

## Related Documentation

- [docs/TRANSLATION.md](docs/TRANSLATION.md) — translation table for Japanese/Chinese comments
- [docs/log.md](docs/log.md) — creator logs and feature journals

---

## License

Creative Circle License — Edition from the original author(s). See [docs/log.md](docs/log.md) for usage terms, restrictions, and full license text.
