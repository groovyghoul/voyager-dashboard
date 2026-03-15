# Lesson 5: The Senior Engineer's "Cheat Sheet"

Before you dive into the code, here are the most common "Hotwire Gotchas" and advanced patterns you'll need for a real-world project like the one you're building with Cube and Fabric.

---

### 1. URL Persistence (`data-turbo-action="advance"`)
By default, Turbo Frames don't update the browser's URL. If your user selects "Q1 2025," they probably want to be able to copy that URL and send it to someone else.
-   **Solution:** Adding `data-turbo-action="advance"` to your `<turbo-frame>` tells Turbo: *"Every time this frame updates, also update the browser's address bar and history."*
-   **Why it's important:** It makes the **Back Button** work for your filters.

### 2. Breaking out of Frames (`target="_top"`)
If you have a link *inside* a Turbo Frame that is supposed to navigate the **whole page** (e.g., a "Logout" button or a "View All" link), it will fail by default because Turbo will try to load the new page *inside* that small frame.
-   **Solution:** Use `<a href="..." data-turbo-frame="_top">` or `<turbo-frame target="_top">`. This tells Turbo: *"Break out of this mini-app and navigate the whole browser."*

### 3. The "Busy" State (UX Feedback)
If your Cube instance or Fabric fetch takes 2-3 seconds, you **must** give the user feedback.
-   **Solution:** Use the `[busy]` CSS selector on your Turbo Frames. Turbo automatically adds this attribute when it's waiting for a response:
    ```css
    turbo-frame[busy] {
      opacity: 0.5;
      cursor: wait;
      filter: grayscale(1);
    }
    ```

### 4. Stimulus Lifecycle Hooks
When you start adding third-party charts (like Highcharts or Chart.js) to your 9 tiles, you'll need to know when an element enters or leaves the page. Stimulus has three built-in "lifecycle" methods:
-   `connect()`: Runs when the element is added to the DOM. (Good for initializing charts).
-   `disconnect()`: Runs when the element is removed. (Good for cleaning up charts/memory).
-   `targetConnected(target)`: Runs when a specific target (like a tile) is added.

### 5. Stimulus "Values" and "Classes"
Instead of storing state in global variables or hidden inputs, use Stimulus **Values**. They are automatically synchronized with data attributes on the HTML.
```javascript
static values = { period: String, count: Number }
// This automatically creates this.periodValue and this.countValue
```

---

### Your Final Study Order:
1.  **Start with `index.html.erb`:** Look at how the frames are structured. Notice the `data-controller` and `data-action` attributes.
2.  **Move to `voyager_controller.rb`:** See how the Ruby logic handles the `params`.
3.  **Check the Stimulus controllers:** See how tiny they are. They are just "glue."
4.  **Review the `education` folder:** Read the lessons while looking at the related code side-by-side.

---

**Mastery Challenge:** 
Open the "Timeline Analysis" section and change the filter. Watch your browser's URL bar. Notice how it updates? That's the power of the "Advance" action you just learned!

Good luck with your project at work! 🖖 You are now a Hotwire Commander.
