json.extract! contato_fornecedor, :id, :nome, :email, :telefone, :contrato_id, :created_at, :updated_at
json.url contato_fornecedor_url(contato_fornecedor, format: :json)
