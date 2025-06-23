class Contrato < ApplicationRecord
    has_many :itens_contrato, dependent: :destroy
    has_many :contato_fornecedors, dependent: :destroy
    has_many :fiscal_contratos, dependent: :destroy
    enum status: { ativo: 0, encerrado: 1, suspenso: 2, renovado: 3 }
    belongs_to :pregao, optional: true
    belongs_to :fornecedor, optional: true
    accepts_nested_attributes_for :pregao
    accepts_nested_attributes_for :itens_contrato, allow_destroy: true, reject_if: :all_blank
    accepts_nested_attributes_for :contato_fornecedors, allow_destroy: true
end
