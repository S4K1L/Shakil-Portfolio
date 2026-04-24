# Shakil Mahmud — Portfolio

> A neon, terminal-inspired Flutter portfolio for **Shakil Mahmud** — Mid-Level
> Flutter Developer & Software Engineer from Dhaka, Bangladesh.

Built with Flutter Web. Designed to feel like you stepped into Shakil's own
developer OS — glitching neon text, a cursor that leaves a trail of light,
a Lottie robot that chases your mouse, and a terminal that boots itself up.

## Features

- Cursor-following Lottie robot + neon particle cursor trail
- Glitch text, glitch image (RGB channel-split), scanline CRT aesthetic
- Typewriter hero with rotating roles + glitch title
- Animated terminal "boot sequence" card
- Animated particle + matrix-rain background + radial mouse-aware gradient
- 3D tilt profile with sweep-gradient neon ring
- Animated counter stats (years, projects, wins, clients)
- Tech-stack marquee
- Services grid with hover lift
- 4-step Process timeline
- Project grid with category filters, feature badges, and deep-dive preview dialog
- Testimonials carousel (auto-rotating)
- FAQ accordion
- Validated contact form that opens pre-filled mailto
- Floating vertical social dock (desktop)
- Scroll progress bar
- Keyboard shortcuts:  `H`, `P`, `A`, `C`, `1–4`, `←/→`
- Full SEO: OG meta, Twitter card, JSON-LD schema, semantic HTML
- Rich boot loader in `web/index.html` with scanlines and flicker

## Tech Stack

- **Flutter** + **Dart**
- **GetX** for routing
- **animate_do** for entrance animations
- **animated_background** for particles
- **lottie** for the cursor-following robot
- **url_launcher** for external links
- **firebase_analytics**
- Custom widgets: `CursorTrail`, `MatrixRain`, `TypewriterText`,
  `TerminalWindow`, `MagneticButton`, `AnimatedCounter`, `GlitchText`,
  `GlitchImage`, `ScrollProgressBar`, `FloatingSocialDock`,
  `StatsSection`, `ServicesSection`, `ProcessTimeline`,
  `TestimonialSection`, `FaqSection`, `ContactForm`, `ProjectCard`.

## Project Structure

```
lib/
├── main.dart                          # App root + scroll behavior + status bar
├── data/
│   └── personal_data.dart             # All content: stats, services, projects, FAQ, testimonials
├── utils/theme/theme.dart             # Design tokens (AppColors + dark theme)
└── views/
    ├── screens/
    │   ├── landing_page.dart          # PageView host + hero + nav + overlays
    │   ├── projects_page.dart         # Filter tabs + grid + preview dialog
    │   ├── about_me_page.dart         # Services, process, skills, xp, edu, wins
    │   └── hire_me_page.dart          # Form, testimonials, FAQ, footer
    └── base/                          # Reusable widgets (see list above)
```

## Run Locally

```bash
flutter pub get
flutter run -d chrome
```

Build for release:

```bash
flutter build web --release
```

## Deploy

Already wired for **Firebase Hosting** (`firebase.json` + `.firebaserc`).

```bash
flutter build web --release
firebase deploy
```

## Keyboard Shortcuts

| Key         | Action            |
| ----------- | ----------------- |
| `H` / `1`   | Home              |
| `P` / `2`   | Projects          |
| `A` / `3`   | About             |
| `C` / `4`   | Hire Me / Contact |
| `→`         | Next page         |
| `←`         | Previous page     |

## Connect

- GitHub:    https://github.com/S4K1L
- LinkedIn:  https://www.linkedin.com/in/s4k1l/
- Email:     codewithshakil@gmail.com
- Phone:     +880 1602 167 548

---

Crafted with Flutter. Made in Bangladesh.
