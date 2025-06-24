class PainelContratosController < ApplicationController
  def index
    ano_6_meses = 6.months.from_now.year.to_s
    mes_6_meses = format("%02d", 6.months.from_now.month)

    ano_3_meses = 3.months.from_now.year.to_s
    mes_3_meses = format("%02d", 3.months.from_now.month)

    @contratos_6_meses = Contrato.where(
      "strftime('%Y', data_vencimento) = ? AND strftime('%m', data_vencimento) <= ?",
      ano_6_meses, mes_6_meses
    )

    @contratos_3_meses = Contrato.where(
      "strftime('%Y', data_vencimento) = ? AND strftime('%m', data_vencimento) <= ?",
      ano_3_meses, mes_3_meses
    )

    @contratos_vigentes = Contrato.where(status: :em_vigor)
    @valor_contratos_vigentes = @contratos_vigentes.sum(:valor_contratacao)

    @contratos_vencidos = Contrato.where(status: :encerrado)
    @contratos_a_vencer = Contrato.where("data_vencimento >= ?", Date.today).order(:data_vencimento)
    @contratos_encerrados = @contratos_vencidos.order(:data_vencimento)

    @contrato = Contrato.all
    @num_contratos_6_meses = @contratos_6_meses.count
    @num_contratos_3_meses = @contratos_3_meses.count
    @num_contratos_vigentes = @contratos_vigentes.count
    @num_contratos_vencidos = @contratos_vencidos.count
    @total_contratos = Contrato.count
    @valor_total_contratos = Contrato.sum(:valor_contratacao)
    @total_contratos_semana = Contrato.where(created_at: 1.week.ago..Time.now).sum(:valor_contratacao)
    @contratos_criados_hoje = Contrato.where("created_at >= ?", Time.zone.today.beginning_of_day).count

    contratos = Contrato.all
    contratos_por_fornecedor_ids = Contrato.group(:fornecedor_id).count
    @contratos_por_fornecedor = {}

    contratos_por_fornecedor_ids.each do |fornecedor_id, count|
      fornecedor_nome = Fornecedor.find(fornecedor_id).nome
      @contratos_por_fornecedor[fornecedor_nome] = count
    end

    @dados_contratos_semana = contratos.map { |contrato| [ contrato.created_at.to_date, contrato.valor_contratacao ] }
  end

  def emb_contratos_index
    @contratos_6_meses = Contrato.where("data_vencimento <= ?", 6.months.from_now.to_date)
    @contratos_3_meses = Contrato.where("data_vencimento <= ?", 3.months.from_now.to_date)

    @contratos_vigentes = Contrato.where(status: :em_vigor)
    @valor_contratos_vigentes = @contratos_vigentes.sum(:valor_contratacao)

    @contratos_vencidos = Contrato.where(status: :encerrado)
    @contratos_a_vencer = Contrato.where("data_vencimento >= ?", Date.today).order(:data_vencimento)
    @contratos_encerrados = @contratos_vencidos.order(:data_vencimento)

    @num_contratos_6_meses = @contratos_6_meses.count
    @num_contratos_3_meses = @contratos_3_meses.count
    @num_contratos_vigentes = @contratos_vigentes.count
    @num_contratos_vencidos = @contratos_vencidos.count
    @total_contratos = Contrato.count
    @valor_total_contratos = Contrato.sum(:valor_contratacao)
    @total_contratos_semana = Contrato.where(created_at: 1.week.ago..Time.now).sum(:valor_contratacao)
    @contratos_criados_hoje = Contrato.where("created_at >= ?", Time.zone.today.beginning_of_day).count

    contratos = Contrato.all
    @dados_contratos_semana = contratos.map { |contrato| [ contrato.created_at.to_date, contrato.valor_contratacao ] }

    CorsService.new.allow_all(response)
    render "index", layout: "embed"
  end
end
