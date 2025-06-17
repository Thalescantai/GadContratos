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

ActiveRecord::Schema[7.2].define(version: 2025_06_17_181445) do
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
    t.string "nome"
    t.decimal "valor_contratacao"
    t.integer "pregao_id"
    t.index ["pregao_id"], name: "index_contratos_on_pregao_id"
  end

  create_table "empenhos", force: :cascade do |t|
    t.integer "contrato_id", null: false
    t.string "identificacao_empenho"
    t.string "elemento_despesa"
    t.string "fonte_pagadora"
    t.date "data_emissao"
    t.date "data_ciencia_fornecedor"
    t.integer "ano_exercicio"
    t.integer "categoria"
    t.text "descricao_elemento_despesa"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contrato_id"], name: "index_empenhos_on_contrato_id"
  end

  create_table "pregaos", force: :cascade do |t|
    t.string "numero"
    t.integer "ano"
    t.string "tipo_registro_preco"
    t.string "ata_registro_preco"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "contratos", "pregaos"
  add_foreign_key "empenhos", "contratos"
end
