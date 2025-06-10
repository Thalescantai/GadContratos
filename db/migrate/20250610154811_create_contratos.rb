class CreateContratos < ActiveRecord::Migration[7.2]
  def change
    create_table :contratos do |t|
      t.string :numero_identificacao
      t.string :objeto
      t.string :tipo_contrato
      t.string :numero_sei
      t.string :unidade_gestora
      t.string :modalidade_licitacao
      t.string :interesse_renovar
      t.string :categoria
      t.date :assinatura_contrato
      t.integer :duracao_meses
      t.integer :status
      t.date :data_inicio
      t.date :data_vencimento

      t.timestamps
    end
  end
end
