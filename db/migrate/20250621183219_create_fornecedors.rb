class CreateFornecedors < ActiveRecord::Migration[7.2]
  def change
    create_table :fornecedors do |t|
      t.string :nome
      t.string :cnpj

      t.timestamps
    end
  end
end
