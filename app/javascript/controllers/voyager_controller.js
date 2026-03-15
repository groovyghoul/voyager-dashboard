import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="voyager"
export default class extends Controller {
  static targets = [ "planetDetails" ]

  updatePlanet(event) {
    const planetId = event.target.value
    const url = `/voyager/planet/${planetId}`

    fetch(url)
      .then(response => response.text())
      .then(html => {
        this.planetDetailsTarget.innerHTML = html
      })
      .catch(error => console.error("Error updating planet:", error))
  }
}
