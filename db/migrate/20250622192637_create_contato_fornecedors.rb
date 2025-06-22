class CreateContatoFornecedors < ActiveRecord::Migration[7.2]
  def change
    create_table :contato_fornecedors do |t|
      t.string :nome
      t.string :email
      t.string :telefone
      t.references :contrato, null: false, foreign_key: true

      t.timestamps
    end
  end
end
