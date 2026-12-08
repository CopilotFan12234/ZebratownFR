# Farmer Pack v1.0

Top-down pixel art for farming games and prototypes. This release contains 129 PNG files at native resolution. Artwork uses the [31 palette by catastrofie](https://lospec.com/palette-list/31).

## Contents

| Folder | Files | Format |
|---|---:|---|
| `tiles/grass` | 16 | 16 × 16 PNG. Grass variants, edges and corners |
| `tiles/dirt` | 6 | 16 × 16 PNG. Four dirt variants, dry farmland and watered farmland |
| `tiles/water` | 5 | 16 × 16 PNG. Water variants |
| `crops` | 24 | 16 × 16 PNG. Carrot, tomato, strawberry and watermelon. Each has a seed item, phases 1–4 and a harvest item |
| `farmer` | 20 | Four 32 × 32 frames per horizontal sheet. Idle, walk, hoe, planting, watering and harvest |
| `animals` | 57 | Four square frames per horizontal sheet. Chicken, duck, pig, sheep, cow and horse |
| `examples` | 1 | 256 × 256 flattened farm map PNG |

## Import

- Tile and crop PNGs are individual images. A 16 × 16 tile occupies one terrain cell.
- Slice animation PNGs left to right on a 4 × 1 grid with no margins or spacing. Chicken and duck use 16 × 16 frames, pig and sheep use 24 × 24, and farmer, cow and horse use 32 × 32.
- Farmer idle and walk include front, back, left and right. The four farming actions and the animal sheets include front, back and side. Preview the side sprite before using a horizontal flip for the opposite direction.
- Animals include idle, walk and eat. The three extra cow sheets are in `animals/cow/alternate`.
- Start with nearest-neighbor filtering for crisp pixels. Animation timings and in-game action events are configured in your game.
- See `asset-index.csv` for file dimensions and frame sizes.

Use the license terms supplied by the creator for this release.
