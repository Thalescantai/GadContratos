json.extract! contrato, :id, :numero_identificacao, :objeto, :tipo_contrato, :numero_sei, :unidade_gestora, :modalidade_licitacao, :interesse_renovar, :categoria, :assinatura_contrato, :duracao_meses, :status, :data_inicio, :data_vencimento, :created_at, :updated_at
json.url contrato_url(contrato, format: :json)
