class AddValorContratacaoAnteriorToExtratos < ActiveRecord::Migration[7.2]
  def change
    add_column :extratos, :valor_contratacao_anterior, :decimal
  end
end
