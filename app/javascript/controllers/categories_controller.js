import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="categories"
export default class extends Controller {
  static targets = ["checkbox", "selectAll"]

  connect() {
    this.updateRequiredState();
  }

  updateRequiredState() {
    const isAnyChecked = this.checkboxTargets.some((cb) => cb.checked)

    this.checkboxTargets.forEach((cb) => {
      cb.required = !isAnyChecked
    })
  }

  toggleAll() {
    const checked = this.selectAllTarget.checked
    this.checkboxTargets.forEach((cb) => {
      cb.checked = checked
    })
    this.updateRequiredState()
  }

  toggleOne() {
    this.updateRequiredState()

    if (this.hasSelectAllTarget) {
      this.selectAllTarget.checked = this.checkboxTargets.every((cb) => cb.checked)
    }
  }
}
