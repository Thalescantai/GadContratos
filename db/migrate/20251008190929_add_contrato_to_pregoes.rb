class AddContratoToPregoes < ActiveRecord::Migration[7.2]
  def change
    add_reference :pregaos, :contrato, foreign_key: true
  end
end
