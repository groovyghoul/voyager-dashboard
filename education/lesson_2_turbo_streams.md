# Lesson 2: The Power of Turbo Streams

Welcome back! Now that you've mastered the foundations of Stimulus and Turbo Frames, it's time to talk about the "surgical" member of the Hotwire family: **Turbo Streams**.

---

### 1. The Scenario: The Local System Scan
In our Voyager Dashboard, we added a **LOCAL SCAN** button. When you click it, a new message appears at the top of your mission log instantly. This is a private, **synchronous** response from the server that only affects your specific session.

### 2. How it Works: Instruction-Based Updates
Unlike Turbo Frames, which swap an entire container, Turbo Streams allow you to send a set of **instructions** to the browser. These instructions tell the page to perform specific actions on any element identified by its ID.

#### The "Holy Trinity" of Turbo Streams:
1.  **The Trigger:** A button or form sends a request (usually `POST`, `PATCH`, or `DELETE`) to the server.
    ```erb
    <%= button_to "LOCAL SCAN", voyager_scan_path, method: :post %>
    ```
2.  **The Controller Response:** The controller identifies that it needs to respond with a Turbo Stream format.
    ```ruby
    def scan
      @timestamp = Time.now.strftime('%H:%M:%S')
      respond_to do |format|
        format.turbo_stream # Looks for scan.turbo_stream.erb
      end
    end
    ```
3.  **The Stream Template:** This is where the instructions live. Instead of rendering a full page, we render a stream action.
    ```erb
    <%# app/views/voyager/scan.turbo_stream.erb %>
    <%= turbo_stream.prepend "broadcast-logs" do %>
      <div class="log-entry system">...</div>
    <% end %>
    ```

### 3. Key Actions in Turbo Streams
Turbo Streams supports several built-in actions:
-   `append`: Add to the end of a container.
-   `prepend`: Add to the beginning of a container (used in our demo).
-   `replace`: Replace the entire element with new HTML.
-   `update`: Replace only the inner content of an element.
-   `remove`: Delete the element from the DOM.
-   `before` / `after`: Insert content relative to an element.

---

### 4. The Teacher’s Secret: When to use Streams vs Frames?

Students often get confused here. Here is the rule of thumb:

*   **Use Turbo Frames** when you are **moving through** content. It’s for navigation within a section (e.g., clicking "Next Page" in a table or switching tabs). It feels like "changing the channel" on a specific TV in your house.
*   **Use Turbo Streams** when you are **changing state**. It’s for reacting to actions (e.g., adding a comment to a list, deleting a task, or receiving a real-time notification). It feels like "sending a messenger" to update a specific note on your wall without making you walk over to the TV.

### 5. Advanced Note: Real-Time Pushes
The true power of Turbo Streams shines when combined with **ActionCable**. While a regular Turbo Stream response only goes to the user who clicked the button, a **Broadcast** (which we'll cover in the next lesson) allows you to push these same instructions to *every* connected user at once!

---

**Mastery Challenge:** 
Try modifying `app/views/voyager/scan.turbo_stream.erb` to use `append` instead of `prepend` and see how the log flow changes!
