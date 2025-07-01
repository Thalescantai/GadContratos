class Extrato < ApplicationRecord
  belongs_to :contrato

  enum tipo: { adicionar: 1, diminuir: 2 }

  after_create :atualizar_valor_contrato

  private

  def atualizar_valor_contrato
    if adicionar?
      contrato.increment!(:valor_contratacao, valor)
    elsif diminuir?
      contrato.decrement!(:valor_contratacao, valor)
    end
  end
end
