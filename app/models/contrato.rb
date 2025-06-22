class Contrato < ApplicationRecord
    has_many :itens_contrato, dependent: :destroy
    enum status: { ativo: 0, encerrado: 1, suspenso: 2, renovado: 3 }
    belongs_to :pregao, optional: true
    belongs_to :fornecedor, optional: true
    accepts_nested_attributes_for :pregao
    accepts_nested_attributes_for :itens_contrato, allow_destroy: true, reject_if: :all_blank
end
