import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "results"]

  connect() {
    this.timeout = null
  }

  search() {
    clearTimeout(this.timeout)
    const query = this.inputTarget.value

    if (query.length < 2) {
      this.resultsTarget.innerHTML = ""
      this.resultsTarget.classList.add("d-none")
      return
    }

    this.timeout = setTimeout(() => {
      fetch(`/search/autocomplete?q=${encodeURIComponent(query)}`)
        .then(r => r.json())
        .then(results => {
          if (results.length === 0) {
            this.resultsTarget.classList.add("d-none")
            return
          }

          this.resultsTarget.innerHTML = results.map(game => `
            <li class="autocomplete-item" data-name="${game.name}">
              ${game.name}
            </li>
          `).join("")

          this.resultsTarget.classList.remove("d-none")

          this.resultsTarget.querySelectorAll(".autocomplete-item").forEach(item => {
            item.addEventListener("click", () => {
              this.inputTarget.value = item.dataset.name
              this.resultsTarget.classList.add("d-none")
              this.inputTarget.closest("form").submit()
            })
          })
        })
    }, 300)
  }

  hide(event) {
    setTimeout(() => this.resultsTarget.classList.add("d-none"), 200)
  }
}
