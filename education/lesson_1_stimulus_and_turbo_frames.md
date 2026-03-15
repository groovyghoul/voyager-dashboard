# Lesson 1: Stimulus and Turbo Frames (Hotwire Foundations)

Welcome to the **Voyager Command Center**! As your guide through the Hotwire universe, I’m thrilled to deconstruct the "magic" behind this dashboard.

In modern Rails, we follow the **Hotwire** (HTML Over The Wire) philosophy: keep the logic on the server and use just enough JavaScript to make the interface feel alive. We used two distinct tools for this: **Stimulus** and **Turbo Frames**.

---

### 1. The Stimulus Technique (The Dropdown)
Stimulus is a "modest" JavaScript framework. It doesn't try to manage your entire UI; it just "sprinkles" behavior onto your HTML.

**The Scenario:** When you change the dropdown, the planet visual and stats update.

**How it works (The "Holy Trinity" of Stimulus):**
1.  **Controllers:** In `index.html.erb`, we have `data-controller="voyager"`. This tells Stimulus: *"Everything inside this div is managed by `voyager_controller.js`."*
2.  **Actions:** The dropdown has `data-action="change->voyager#updatePlanet"`. This says: *"On the 'change' event, call the `updatePlanet` function in the 'voyager' controller."*
3.  **Targets:** The container for the planet details has `data-voyager-target="planetDetails"`. This allows the JS to find that specific element easily without using fragile IDs or CSS classes.

**The Code (simplified):**
```javascript
// app/javascript/controllers/voyager_controller.js
updatePlanet(event) {
  const planetId = event.target.value
  fetch(`/voyager/planet/${planetId}`) // 1. Go to the server
    .then(response => response.text())   // 2. Get the HTML partial
    .then(html => {
      this.planetDetailsTarget.innerHTML = html // 3. Swap it in!
    })
}
```
**Why use Stimulus here?** We used Stimulus because we wanted a **manual trigger** (the dropdown change) and potentially more complex JS behavior (like triggering CSS animations) that goes beyond simple link clicks.

---

### 2. The Turbo Frame Technique (The Feed Buttons)
Turbo Frames are pure Rails magic. They allow you to turn any part of a page into an independent "mini-page."

**The Scenario:** Clicking the "Summary" or "Technical" buttons updates the feed without touching the rest of the dashboard.

**How it works:**
In `index.html.erb`, we wrapped the feed in a `<turbo-frame id="mission_feed">`. When you click a link inside a frame (or a link that targets that frame via `data-turbo-frame`), Turbo intercepts the click.

1.  **The Request:** Rails receives a normal request for the `voyager/feed/technical` page.
2.  **The Response:** The server sends back the HTML. 
3.  **The Swap:** Turbo looks for a `<turbo-frame id="mission_feed">` in the response. It extracts **only** the content of that frame and swaps it into the current page. Everything else in the response is ignored!

**The Code:**
```erb
<%# index.html.erb %>
<%= link_to "SUMMARY", voyager_feed_path(type: "summary"), data: { turbo_frame: "mission_feed" } %>

<turbo-frame id="mission_feed">
  <!-- Content here is automatically swapped when the link is clicked -->
</turbo-frame>
```

**Why use Turbo Frames here?** It requires **zero JavaScript**. It's the most efficient way to handle "tabbed" content or partial page updates where you're simply navigating between different server-side views.

---

### 3. The Teacher’s Secret: Stimulus vs. Turbo Frames
A common question students ask is: *"Which one should I use?"*

*   **Use Turbo Frames** when you are **navigating**. If clicking a link or submitting a form should update a specific section of the page with content from the server, let Turbo do the heavy lifting.
*   **Use Stimulus** when you need **interaction**. If you need to react to events (scroll, click, change), handle local state, or bridge the gap between HTML and a JS library (like a chart or a map), Stimulus is your tool.

In our Voyager Dashboard, the **Dropdown (Stimulus)** feels like an interactive control panel, while the **Feed Buttons (Turbo Frames)** feel like navigating through different mission logs.
