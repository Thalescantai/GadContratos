class CreatePregaos < ActiveRecord::Migration[7.2]
  def change
    create_table :pregaos do |t|
      t.string :numero
      t.integer :ano
      t.string :tipo_registro_preco
      t.string :ata_registro_preco

      t.timestamps
    end
  end
end
