class AddFornecedorToContratos < ActiveRecord::Migration[7.2]
  def change
    add_reference :contratos, :fornecedor, null: true, foreign_key: true
  end
end
