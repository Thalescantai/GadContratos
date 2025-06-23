class CreateFiscalContratos < ActiveRecord::Migration[7.2]
  def change
    create_table :fiscal_contratos do |t|
      t.string :fiscal
      t.string :cpf_fiscal
      t.string :setor_fiscal
      t.string :fiscal_email
      t.string :suplente
      t.string :cpf_suplente
      t.string :setor_suplente
      t.string :email_suplente
      t.references :contrato, null: false, foreign_key: true

      t.timestamps
    end
  end
end
