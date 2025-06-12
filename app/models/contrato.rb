class Contrato < ApplicationRecord
    has_many :empenhos, inverse_of: :contrato, dependent: :destroy
    accepts_nested_attributes_for :empenhos, allow_destroy: true
    enum status: { ativo: 0, encerrado: 1, suspenso: 2, renovado: 3 }
    enum tipo_contrato: { compra: 0, servico: 1, locacao: 2, outros: 3 }
end
