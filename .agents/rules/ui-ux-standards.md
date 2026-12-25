# UI/UX Standards — Premium AMOLED Dark Interface

## AMOLED Design System
- **True-Black Canvas**: Use `#000000` for primary backgrounds to maximize OLED power savings and contrast; use elevated dark surfaces (`#0A0A0C`, `#121216`, `#1C1C22`) with subtle 1px hairline borders (`rgba(255,255,255,0.08)`) for cards, sheets, and mini-players instead of heavy drop shadows.
- **Dynamic Accent System**: Extract muted, high-contrast accent colors from the active album artwork with WCAG AA contrast clamping (`>= 4.5:1` for body text, `>= 3:1` for large text/icons) against `#000000` and elevated surfaces.
- **Typography**: Clear hierarchy with tabular numerals (`FontFeature.tabularFigures()`) for track durations, seekbar timestamps, sample rates (`96 kHz / 24-bit`), and EQ dB readouts so numbers never jitter during playback.

## Responsive Layouts & Navigation
- Support compact phones, foldables, and tablets cleanly using `LayoutBuilder` / `MediaQuery.sizeOf(context)` breakpoints.
- Keep primary navigation ergonomic for one-handed use (bottom navigation bar + persistent mini-player above it, expanding smoothly into the full Now Playing screen).
- Respect system safe areas (`SafeArea`), gesture navigation insets, and notch/cutout geometry.

## Animations & Smooth Interactions
- Target 60/120fps fluid motion: animate only compositor-friendly properties (`Transform`, `Opacity`, `SlideTransition`, `CustomPainter` with `RepaintBoundary`).
- Use `Hero` / shared-element or custom sheet transitions for Mini-Player ↔ Now Playing expansion, and gesture-driven scrubbing on seekbars and volume/EQ sliders with haptic feedback (`HapticFeedback.selectionClick` / `lightImpact`).
- Honor `MediaQuery.disableAnimationsOf(context)` (Reduce Motion) by simplifying or disabling non-essential motion.

## Accessibility & Audio Transparency
- Provide semantic labels (`Semantics`) for all icon-only transport controls (Play/Pause, Next, Previous, Shuffle, Repeat, Favorite, EQ toggle).
- Maintain minimum `48x48 dp` touch targets on all interactive controls.
- Display honest, real-time audio signal path badges (Source format -> DSP -> Output device/rate) derived from actual native engine telemetry.
