class AddValorContratacaoToContratos < ActiveRecord::Migration[7.2]
  def change
    add_column :contratos, :valor_contratacao, :decimal
  end
end
