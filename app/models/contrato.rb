class Contrato < ApplicationRecord
    enum status: { ativo: 0, encerrado: 1, suspenso: 2, renovado: 3 }
end
