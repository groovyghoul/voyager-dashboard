# GEMINI.md - Voyager Dashboard

This project is an immersive, space-themed Ruby on Rails 8.1 application designed as a pedagogical demonstration for **Hotwire** (Stimulus, Turbo Frames, and Turbo Streams). It features a "really good" UI built with Vanilla CSS, glassmorphism, and neon accents.

## Project Overview

- **Purpose:** Educational demo of modern Rails frontend techniques (Hotwire).
- **Primary Stack:**
  - **Framework:** Ruby on Rails 8.1
  - **Database:** SQLite3
  - **Frontend:** Hotwire (Turbo Rails, Stimulus Rails)
  - **Styling:** Vanilla CSS (located in `app/assets/stylesheets/app.css`)
  - **Assets:** Propshaft, Importmaps
  - **Background Jobs/Real-time:** Solid Queue, Solid Cable

## Architecture & Logic

The application logic is centered around `VoyagerController`, which manages:
- **System Overview:** Dynamic planet details updated via Stimulus (`voyager_controller.js`).
- **Mission Intelligence:** Data feeds switched via Turbo Frames.
- **Signal Broadcasts:** Real-time updates using Turbo Streams and Action Cable.
- **Sensor Scans:** Synchronous Turbo Stream responses.

### Key Files
- `app/controllers/voyager_controller.rb`: Main backend logic.
- `app/javascript/controllers/voyager_controller.js`: Stimulus controller for dropdown interactions.
- `app/views/voyager/index.html.erb`: The primary dashboard view.
- `app/assets/stylesheets/app.css`: Custom space theme styles.

## Building and Running

### Prerequisites
- Ruby (check `.ruby-version`)
- Bundler

### Commands
- **Install Dependencies:** `bundle install`
- **Start Server:** `bin/dev` (or `bin/rails server`)
- **Run Tests:** `bin/rails test` (TODO: Verify if tests are implemented)
- **Linting:** `bin/rubocop`

## Development Conventions

- **Hotwire First:** Prefer Turbo Frames and Turbo Streams for dynamic updates over manual AJAX/JSON fetching where possible.
- **Stimulus for "Sprinkles":** Use Stimulus for DOM-specific behavior (e.g., event listeners, simple class toggles).
- **Vanilla CSS:** Maintain the "Space Theme" aesthetic using standard CSS variables and utility classes defined in `app.css`.
- **Educational Context:** Refer to the files in `education/` for specific lesson-based implementation details:
  - `lesson_1_stimulus_and_turbo_frames.md`
  - `lesson_2_turbo_streams.md`
  - `lesson_3_action_cable.md`
  - `lesson_4_pro_pattern_filtering.md`
  - `lesson_5_senior_cheat_sheet.md`
  - `lesson_6_the_relay_race.md`

## AI Interaction Guidelines

- When suggesting UI changes, stick to the **Deep Space / Glassmorphism** theme.
- For dynamic features, prioritize **Turbo Streams** or **Turbo Frames** to maintain the "Rails Way."
- The data is currently mocked in `VoyagerController::PLANETS` and `VoyagerController::FEEDS`. If expanding the project, consider moving these to Active Record models.
