# Lesson 4: The Pro Pattern (Filtering Sections with Turbo Frames)

In professional applications—like the one you're working on with Cube and Fabric—you often need a specific section of the page to update based on a filter (like a Time Period dropdown) without affecting anything else.

The "Gold Standard" for this in Hotwire is the **Turbo Frame + Stimulus Auto-Submit** pattern.

---

### 1. The Scenario: Timeline Analysis
In our Voyager Dashboard, we added a **Timeline Analysis** card. It contains a "Stardate Period" dropdown and 4 different data tiles. When you change the period, only that card updates its data, simulating a fetch from a semantic layer like Fabric.

### 2. How it Works: The "Mini-App" Pattern
We treat the entire section as an independent mini-application by wrapping it in a `<turbo-frame>`.

#### Step A: The Frame & Form (View)
Everything related to the filter and the tiles is inside the same frame. We use a standard Rails `form_with` that defaults to a `GET` request.
```erb
<turbo-frame id="timeline_analysis">
  <%= form_with url: root_path, method: :get, data: { controller: "autosave", turbo_frame: "timeline_analysis" } do |f| %>
    <%= f.select :time_period, ..., data: { action: "change->autosave#submit" } %>
  <% end %>

  <div class="tiles">
    <!-- Tiles use the @data variables from the controller -->
  </div>
</turbo-frame>
```

#### Step B: The Auto-Submit (Stimulus)
**Wait, why do we need Stimulus here?** 
Normally, an HTML form requires a user to click a "Submit" button. If we had a button, we would need **ZERO JavaScript**. However, for a professional UX, we want the section to update as soon as the dropdown changes. 

Stimulus is used *only* as a bridge to "click the invisible submit button" for the user.
```javascript
// app/javascript/controllers/autosave_controller.js
submit() {
  this.element.requestSubmit() // This is the ONLY thing Stimulus does!
}
```
**Turbo** then takes over, performs the network request, and swaps the HTML.

#### Step C: The Backend (Controller)
The controller doesn't need any special Hotwire code! It just reads the `params[:time_period]`, fetches the data (e.g., from Cube), and renders the index page. Turbo handles the rest.
```ruby
def index
  @time_period = params[:time_period] || "2025"
  @data = CubeService.fetch(@time_period)
end
```

---

### 3. Why this is the "Best" Technique for your Work Project:

1.  **Zero Manual DOM Updates:** You don't have to write JS to update each of your 9 tiles. You just update your Rails `@variables` and the HTML template.
2.  **Built-in Loading States:** Turbo Frames automatically get a `busy` attribute while waiting for the server. You can use CSS to show a spinner or blur the tiles while the Cube instance is processing:
    ```css
    turbo-frame[busy] { opacity: 0.5; cursor: wait; }
    ```
3.  **URL State:** Because we use a `GET` request, the selected period becomes part of the URL (e.g., `?time_period=Q1_2025`). If you use `data-turbo-action="advance"` on the frame, the browser's back button will even work correctly!
4.  **Isolation:** If another team is working on a different section of the same page, your Turbo Frame ensures your changes won't break their code, and vice versa.

---

### The Teacher’s Secret: Turbo Frames vs. Stimulus Fetch
If you used Stimulus `fetch()`, you would have to:
1. Write JS to send the request.
2. Write JS to receive the JSON.
3. Write JS to find 9 different elements and update their text.

With **Turbo Frames**, you write **Zero JS** for the UI update. You just write HTML. That is the true power of Hotwire.

---

**Mastery Challenge:** 
Try adding a 5th tile to the "Timeline Analysis" section in `index.html.erb`. Notice how you don't have to touch any JavaScript to make it work with the filter!
