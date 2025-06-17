class AddPregaoToContratos < ActiveRecord::Migration[7.2]
  def change
     add_reference :contratos, :pregao, foreign_key: true, null: true
  end
end
