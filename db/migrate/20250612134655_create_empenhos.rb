class CreateEmpenhos < ActiveRecord::Migration[7.2]
  def change
    create_table :empenhos do |t|
      t.references :contrato, null: false, foreign_key: true
      t.string :identificacao_empenho
      t.string :elemento_despesa
      t.string :fonte_pagadora
      t.date :data_emissao
      t.date :data_ciencia_fornecedor
      t.integer :ano_exercicio
      t.integer :categoria
      t.text :descricao_elemento_despesa

      t.timestamps
    end
  end
end
