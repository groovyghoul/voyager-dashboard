# Lesson 6: The "Relay Race" (Connecting the Parts)

One of the most common points of confusion for developers learning Hotwire is how the different pieces "talk" to each other. How does a dropdown change in your browser magically result in your Rails controller updating 9 specific tiles?

Think of it as a **Relay Race** where four different technologies pass the baton to each other.

---

### 1. The Starting Line: The HTML Form
In your `index.html.erb`, you have a standard Rails `form_with`. This is the "map" for the entire race.
```erb
<%= form_with url: root_path, method: :get, data: { controller: "autosave", turbo_frame: "timeline_analysis" } do |f| %>
```
-   **`url: root_path`**: The destination (the finish line).
-   **`method: :get`**: How we're getting there (carrying the data in the URL).
-   **`data-controller="autosave"`**: Attaches the Stimulus "runner."
-   **`data-turbo-frame="timeline_analysis"`**: Tells Turbo to only update this specific "mini-app" frame.

### 2. The First Exchange: Stimulus (`autosave#submit`)
HTML dropdowns don't know how to submit forms automatically. Stimulus is the "runner" that bridges this gap.
```javascript
// app/javascript/controllers/autosave_controller.js
submit() {
  this.element.requestSubmit()
}
```
When the user picks a new Time Period, Stimulus "clicks the invisible submit button" using `requestSubmit()`.

### 3. The Second Exchange: Turbo (The Interceptor)
Normally, a form submission would refresh the **entire page**. But Turbo is listening! 
-   **Turbo intercepts** the form submission.
-   It sees the `data-turbo-frame="timeline_analysis"` attribute.
-   Instead of a full page load, it sends a background request to the server (e.g., `GET /?time_period=Q1_2025`).

### 4. The Third Exchange: Rails Routes & Controller
The request arrives at your Rails server. 
-   **Routes**: `config/routes.rb` sees a request for the root path (`/`) and sends it to `VoyagerController#index`.
-   **Controller**: The `index` action reads the "Time Period" from the URL parameters.
    ```ruby
    def index
      # params[:time_period] is now "Q1_2025"
      @time_period = params[:time_period] || "2025"
      @sensor_readings = fetch_from_cube(@time_period)
    end
    ```
-   **View**: Rails renders the `index.html.erb` page (with the updated `@sensor_readings`) and sends it back to the browser.

### 5. The Finish Line: Turbo (The Surgeon)
Turbo receives the full HTML of the index page from the server.
-   It looks for the `<turbo-frame id="timeline_analysis">` in the response.
-   It ignores everything else in the response (the header, the footer, the other sections).
-   It surgically swaps out the old tiles in your browser with the new ones from the response.

---

### The Teacher's Summary (The "Relay Race"):
1.  **User** changes the dropdown.
2.  **Stimulus** (`autosave_controller`) fires `requestSubmit()`.
3.  **Turbo** intercepts the form, sees it's going to `root_path`, and sends a background request to the server.
4.  **Rails Routes** sees the request for `root_path` and points it to `VoyagerController#index`.
5.  **VoyagerController** reads the `params[:time_period]`, updates the data, and renders the view.
6.  **Turbo** receives the response and surgically swaps the tiles in your **Turbo Frame**.

---

### Why this is the "Best" way to work
By using this "Relay Race" pattern:
1.  **Your Controller stays simple**: It just handles parameters and fetches data.
2.  **Your JavaScript stays tiny**: It only handles the user's interaction (the dropdown change).
3.  **Your UI stays fast**: Only the relevant section of the page is updated, giving your users a seamless, modern experience.

This is the exact architecture you should use for your **Cube/Fabric Dashboard**. It’s clean, professional, and utilizes the full power of the Rails ecosystem! 🚀
