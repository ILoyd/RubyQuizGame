import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="tokens"
export default class extends Controller {
  static targets = ["input", "submit"]
  static values = { max: Number }

  connect() {
    this.validate()
  }

  validate() {
    let currentSum = 0

    this.inputTargets.forEach((input) => {
      currentSum += parseInt(input.value, 10) || 0
    })

    this.submitTarget.disabled = (currentSum !== this.maxValue)
  }
}
