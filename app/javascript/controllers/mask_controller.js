import { Controller } from "@hotwired/stimulus"
import IMask from "imask"

export default class extends Controller {
  static values = {
    type: String
  }

  connect() {
    let maskOptions = null

    switch (this.typeValue) {
      case 'cpf':
        maskOptions = { mask: '000.000.000-00' }
        break
      case 'phone':
        maskOptions = { mask: '(00) 00000-0000' }
        break
      case 'cep':
        maskOptions = { mask: '00000-000' }
        break
      case 'real':
        maskOptions = {
          mask: Number,
          thousandsSeparator: '.',
          radix: ',',
          scale: 2,
          signed: false,
          padFractionalZeros: true,
          normalizeZeros: true,
          min: 0
        }
        break
      case 'decimal':
        maskOptions = {
          mask: Number,
          thousandsSeparator: '.',
          radix: ',',
          scale: 2,
          signed: false,
          padFractionalZeros: true,
          normalizeZeros: true
        }
        break
    }

    if (maskOptions) {
      IMask(this.element, maskOptions)
    } else {
      console.warn("Máscara não definida para:", this.typeValue)
    }
  }
}