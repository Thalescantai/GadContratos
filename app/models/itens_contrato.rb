class ItensContrato < ApplicationRecord
  belongs_to :contrato

  validates :item, presence: true
  validates :quantidade, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :valor_unitario, numericality: { greater_than_or_equal_to: 0 }
end
