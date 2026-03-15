# Voyager Dashboard: Stimulus & Turbo Frames Demo

An immersive, space-themed Ruby on Rails application demonstrating Hotwire (Stimulus and Turbo Frames) for dynamic UI updates.

Written with the help of Gemini CLI to learn how Turbo Frames and Stimulus work in a Ruby on Rails application.

## Application Highlights
- **Stimulus (Dropdown Change):** The "System Overview" section uses a Stimulus controller (`voyager_controller.js`) to listen for a `change` event on the star system dropdown. It dynamically fetches and updates the planet's details (gravity, distance, etc.) and its visual representation without a page reload.
- **Turbo Frames (Button Events):** The "Mission Intelligence" section demonstrates Turbo Frames. Clicking the **Summary**, **Technical**, or **Records** buttons sends a request that replaces only the content within the `<turbo-frame>` with a new data feed, providing a seamless SPA-like experience.
- **"Really Good" UI:** Built with Vanilla CSS, the dashboard features a deep-space dark theme, glassmorphism (semi-transparent blurred cards), neon accents, and CSS-only planet illustrations with glowing effects and scanline animations.

## Key Implementation Files
- **Controller:** `app/controllers/voyager_controller.rb` (Handles the main logic and partial rendering).
- **Stimulus:** `app/javascript/controllers/voyager_controller.js` (Manages the dropdown interaction).
- **Views:** 
  - `app/views/voyager/index.html.erb` (The main dashboard).
  - `app/views/voyager/_planet_details.html.erb` (Updated via Stimulus).
  - `app/views/voyager/_mission_feed.html.erb` (Updated via Turbo Frame).
- **Styles:** `app/assets/stylesheets/app.css` (The custom space theme).

## How to Run the Application
1.  **Navigate to the directory:**
    ```bash
    cd /home/richard/source/learning/ai/voyager-dashboard
    ```
2.  **Start the Rails server:**
    ```bash
    bin/rails server
    ```
3.  **Explore:**
    Open your browser and visit `http://localhost:3000`.
