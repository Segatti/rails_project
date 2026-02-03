import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tab", "hidden"]

  connect() {
    // Inicializar tabs se houver valor no hidden field
    if (this.hasHiddenTarget && this.hiddenTarget.value) {
      this.selectTab(this.hiddenTarget.value)
    }
  }

  select(event) {
    event.preventDefault()
    event.stopPropagation()
    const value = event.currentTarget.dataset.value
    if (value) {
      this.selectTab(value)
    }
  }

  selectTab(value) {
    // Atualizar campo hidden
    if (this.hasHiddenTarget) {
      this.hiddenTarget.value = value
      // Disparar evento change para garantir que o formulário reconheça
      this.hiddenTarget.dispatchEvent(new Event('change', { bubbles: true }))
    }

    // Atualizar estado visual das tabs
    this.tabTargets.forEach(tab => {
      const tabValue = tab.getAttribute('data-value')
      if (tabValue === value) {
        tab.classList.add("active")
      } else {
        tab.classList.remove("active")
      }
    })
  }
}
