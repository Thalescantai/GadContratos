class CreateExtratos < ActiveRecord::Migration[7.2]
  def change
    create_table :extratos do |t|
      t.references :contrato, null: false, foreign_key: true
      t.integer :tipo
      t.decimal :valor
      t.string :descricao

      t.timestamps
    end
  end
end
