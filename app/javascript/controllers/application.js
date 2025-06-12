import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "template", "item", "destroyField"]
  
  connect() {
    // Inicializa o índice baseado no número de itens existentes
    this.index = this.itemTargets.length
  }

  add(event) {
    event.preventDefault()
    
    // Cria um novo elemento a partir do template
    const content = this.templateTarget.innerHTML
      .replace(/NEW_RECORD/g, new Date().getTime())
    
    // Insere o novo elemento no container
    this.containerTarget.insertAdjacentHTML('beforeend', content)
    this.index++
  }

  remove(event) {
    event.preventDefault()
    
    const item = event.target.closest("[data-empenhos-target='item']")
    const destroyField = item.querySelector("[data-empenhos-target='destroyField']")
    
    if (destroyField) {
      // Para registros existentes (que vem do banco), marcamos para destruição
      destroyField.value = "1"
      item.style.display = "none"
    } else {
      // Para novos registros (ainda não salvos), simplesmente removemos
      item.remove()
    }
  }
}