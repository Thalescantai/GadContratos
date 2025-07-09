class Extrato < ApplicationRecord
  belongs_to :contrato

  enum tipo: { adicionar: 1, desconto: 2 }

  before_create :registrar_valor_anterior
  after_create :atualizar_valor_contrato

  private

  def registrar_valor_anterior
    self.valor_contratacao_anterior = contrato.valor_contratacao
  end

  def atualizar_valor_contrato
    if adicionar?
      contrato.increment!(:valor_contratacao, valor)
    elsif desconto?
      contrato.decrement!(:valor_contratacao, valor)
    end
  end
end
