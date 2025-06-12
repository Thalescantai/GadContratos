class AddNomeToContratos < ActiveRecord::Migration[7.2]
  def change
    add_column :contratos, :nome, :string
  end
end
