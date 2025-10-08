class Pregao < ApplicationRecord
  # Associação bidirecional com Contrato
  belongs_to :contrato, optional: true

  # Caso queira que um Pregão possa ter vários contratos (em vez de 1 só),
  # você pode inverter isso depois e usar: has_many :contratos

  # Validações básicas (opcional, mas recomendadas)
  validates :numero, presence: true
  validates :ano, presence: true

  # Para uso com Ransack (caso use busca no sistema)
  def self.ransackable_attributes(auth_object = nil)
    %w[id numero ano tipo_registro_preco ata_registro_preco created_at updated_at]
  end
end
