# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_10_08_190929) do
  create_table "contato_fornecedors", force: :cascade do |t|
    t.string "nome"
    t.string "email"
    t.string "telefone"
    t.integer "contrato_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contrato_id"], name: "index_contato_fornecedors_on_contrato_id"
  end

  create_table "contratos", force: :cascade do |t|
    t.string "numero_identificacao"
    t.string "objeto"
    t.string "tipo_contrato"
    t.string "numero_sei"
    t.string "unidade_gestora"
    t.string "modalidade_licitacao"
    t.string "interesse_renovar"
    t.string "categoria"
    t.date "assinatura_contrato"
    t.integer "duracao_meses"
    t.integer "status"
    t.date "data_inicio"
    t.date "data_vencimento"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "valor_contratacao"
    t.integer "pregao_id"
    t.integer "fornecedor_id"
    t.index ["fornecedor_id"], name: "index_contratos_on_fornecedor_id"
    t.index ["pregao_id"], name: "index_contratos_on_pregao_id"
  end

  create_table "extratos", force: :cascade do |t|
    t.integer "contrato_id", null: false
    t.integer "tipo"
    t.decimal "valor"
    t.string "descricao"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "valor_contratacao_anterior"
    t.index ["contrato_id"], name: "index_extratos_on_contrato_id"
  end

  create_table "fiscal_contratos", force: :cascade do |t|
    t.string "fiscal"
    t.string "cpf_fiscal"
    t.string "setor_fiscal"
    t.string "fiscal_email"
    t.string "suplente"
    t.string "cpf_suplente"
    t.string "setor_suplente"
    t.string "email_suplente"
    t.integer "contrato_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contrato_id"], name: "index_fiscal_contratos_on_contrato_id"
  end

  create_table "fornecedors", force: :cascade do |t|
    t.string "nome"
    t.string "cnpj"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "itens_contratos", force: :cascade do |t|
    t.string "item"
    t.integer "quantidade"
    t.decimal "valor_unitario", precision: 10, scale: 2
    t.integer "contrato_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contrato_id"], name: "index_itens_contratos_on_contrato_id"
  end

  create_table "pregaos", force: :cascade do |t|
    t.string "numero"
    t.integer "ano"
    t.string "tipo_registro_preco"
    t.string "ata_registro_preco"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "contrato_id"
    t.index ["contrato_id"], name: "index_pregaos_on_contrato_id"
  end

  create_table "valor_contrato_historicos", force: :cascade do |t|
    t.integer "contrato_id", null: false
    t.decimal "valor_anterior"
    t.decimal "valor_alteracao"
    t.string "operacao"
    t.text "observacao"
    t.string "usuario"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contrato_id"], name: "index_valor_contrato_historicos_on_contrato_id"
  end

  add_foreign_key "contato_fornecedors", "contratos"
  add_foreign_key "contratos", "fornecedors"
  add_foreign_key "contratos", "pregaos"
  add_foreign_key "extratos", "contratos"
  add_foreign_key "fiscal_contratos", "contratos"
  add_foreign_key "itens_contratos", "contratos"
  add_foreign_key "pregaos", "contratos"
  add_foreign_key "valor_contrato_historicos", "contratos"
end
