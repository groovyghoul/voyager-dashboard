# Lesson 3: Interstellar Broadcasting with ActionCable

Welcome to the final frontier of Hotwire: **ActionCable**! If Turbo Streams are the "surgical messengers" that update a specific page, ActionCable is the **interstellar radio network** that sends those messengers to *every* voyager in the fleet at once.

---

### 1. The Scenario: The Shared Mission Log
In our previous lesson, Turbo Streams updated your own page when you clicked a button. Now, we’ve upgraded the **Communications Beacon**. When you click "BROADCAST SIGNAL", the message appears instantly for **every explorer** currently viewing the dashboard—not just the one who clicked the button.

### 2. How it Works: The WebSocket Highway
Normally, the web works on a Request-Response model: the browser asks, and the server answers. **ActionCable** uses **WebSockets**, which create a persistent, two-way connection between the browser and the server.

#### The ActionCable Flow:
1.  **The Subscription (Tune In):** We use a simple helper in our view to tell the browser to listen to a specific "channel" or "frequency."
    ```erb
    <%# app/views/voyager/index.html.erb %>
    <%= turbo_stream_from "voyager_signals" %>
    ```
2.  **The Broadcast (Transmission):** When the server has something new, it doesn't wait for a request. It "pushes" an instruction to everyone subscribed to that channel.
    ```ruby
    # app/controllers/voyager_controller.rb
    Turbo::StreamsChannel.broadcast_prepend_to(
      "voyager_signals",
      target: "broadcast-logs",
      partial: "voyager/broadcast_log",
      locals: { message: "Incoming Signal..." }
    )
    ```
3.  **The Instant Update:** Every browser receives the message over the WebSocket and Turbo executes the instruction immediately.

### 3. Key Concepts
-   **Channel:** The specific stream or "topic" of information (e.g., `voyager_signals`).
-   **Subscription:** The browser's active connection to that channel.
-   **Broadcast:** The act of sending a Turbo Stream instruction from the server to all subscribers.

---

### 4. The Teacher’s Secret: When to use ActionCable?

ActionCable is for **shared reality**.

*   **DON'T** use it for things that only affect the current user (standard Turbo Frames or Streams are faster and simpler).
*   **DO** use it for:
    -   Live chat messages.
    -   Real-time notifications (e.g., "New alert from the sensor array!").
    -   Collaborative tools where multiple people see the same data changing.
    -   Shared dashboards like our Voyager Command Center.

### 5. Final Hierarchy of Hotwire
1.  **Stimulus:** Local interaction (My control panel).
2.  **Turbo Frames:** Personal navigation (My log book).
3.  **Turbo Streams:** Personal feedback (My response).
4.  **ActionCable:** Shared reality (Our mission).

---

**Mastery Challenge:** 
Open your dashboard in two separate browser windows (or different browsers). Click the "BROADCAST SIGNAL" button in one and watch how the other window updates instantly without any user interaction!
