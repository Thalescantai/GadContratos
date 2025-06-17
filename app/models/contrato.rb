class Contrato < ApplicationRecord
    enum status: { ativo: 0, encerrado: 1, suspenso: 2, renovado: 3 }
    belongs_to :pregao, optional: true
    accepts_nested_attributes_for :pregao
end
