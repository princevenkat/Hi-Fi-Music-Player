# UI/UX Design Reference — AMOLED Hi-Fi Interface

## 1. Color Palette & Surfaces

| Token | Hex / Value | Usage |
| :--- | :--- | :--- |
| `bgCanvas` | `#000000` | Primary scaffold & OLED true-black background |
| `bgSurface1` | `#0A0A0C` | Bottom navigation, mini-player base |
| `bgSurface2` | `#121216` | Cards, list tiles, bottom sheets |
| `bgSurface3` | `#1C1C22` | Active controls, chips, EQ sliders track |
| `borderSubtle` | `rgba(255,255,255,0.08)` | 1px hairline dividers and card outlines |
| `textPrimary` | `#F5F5F7` | Track titles, primary headings |
| `textSecondary` | `#A1A1AA` | Artist/album names, secondary labels |
| `textMuted` | `#71717A` | Inactive icons, metadata captions |
| `accentDefault` | `#38BDF8` (fallback) | Overridden dynamically by clamped album-art accent |

## 2. Dynamic Album-Art Accent Rules

- Extract dominant/vibrant color from cover art in a background isolate.
- Clamp luminance/saturation so contrast against `#000000` and `#121216` meets **WCAG AA** (`>= 4.5:1` for text, `>= 3.0:1` for icons/progress bars).
- Fall back smoothly to `accentDefault` when artwork is missing or too dark/desaturated.

## 3. Core Screens & Components

1. **Mini-Player**: Persistent bar above bottom navigation showing thumbnail, title/artist, play/pause, next, and thin top progress bar. Swiping up or tapping expands smoothly into Now Playing.
2. **Now Playing**:
   - Large album artwork with subtle ambient glow (low-alpha radial gradient, never washing out `#000000`).
   - **Audio Signal Path Pill**: Compact, tappable badge (e.g., `FLAC 96kHz/24-bit -> EQ -> USB DAC 96kHz`) opening a detailed Signal Path Inspector sheet with actual engine telemetry.
   - Precision seekbar with scrubbed preview timestamp (`tabularFigures`) and haptic ticks.
   - Ergonomic transport controls (`48x48 dp` minimum touch targets) with `Semantics` labels.
3. **Library**: Fast `SliverList` / `CustomScrollView` with alphabetical fast-scroller, Tracks / Albums / Artists / Folders / Playlists tabs.
4. **Equalizer & DSP**: Interactive frequency-response curve (`CustomPainter` inside `RepaintBoundary`), per-band sliders, preamp, ReplayGain toggle, and preset selector.

## 4. Motion & Accessibility

- Use `CurvedAnimation` with `Curves.easeOutCubic` / spring physics for sheet expansion.
- Respect `MediaQuery.disableAnimationsOf(context)` to disable non-essential transitions and marquees.
- Support landscape / tablet split-view (`NavigationRail` + side-by-side library & Now Playing panel) at `width >= 600 dp`.
