class CreateItensContratos < ActiveRecord::Migration[7.2]
  def change
    create_table :itens_contratos do |t|
      t.string :item
      t.integer :quantidade
      t.decimal :valor_unitario, precision: 10, scale: 2
      t.references :contrato, null: false, foreign_key: true

      t.timestamps
    end
  end
end
