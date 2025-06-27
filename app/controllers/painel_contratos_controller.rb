class PainelContratosController < ApplicationController
  def index
    data_atual = Date.current
    data_3_meses = 3.months.from_now.to_date
    data_6_meses = 6.months.from_now.to_date

    # Contratos que vencem entre 6 e 3 meses (exclusivo)
    @contratos_6_a_3_meses = Contrato.where(
      "data_vencimento > ? AND data_vencimento <= ?",
      data_3_meses, data_6_meses
    )

    # Contratos que vencem em até 3 meses (inclusive)
    @contratos_3_meses = Contrato.where(
      "data_vencimento > ? AND data_vencimento <= ?",
      data_atual, data_3_meses
    )

    # Contratos que já venceram
    @contratos_vencidos = Contrato.where("data_vencimento <= ?", data_atual)

    @contratos_vigentes = Contrato.where(status: :ativo)
    @valor_contratos_vigentes = @contratos_vigentes.sum(:valor_contratacao)

    @contratos_a_vencer = Contrato.where("data_vencimento > ?", data_atual).order(:data_vencimento)
    @contratos_encerrados = @contratos_vencidos.order(:data_vencimento)

    @num_contratos_6_a_3_meses = @contratos_6_a_3_meses.count
    @num_contratos_3_meses = @contratos_3_meses.count
    @num_contratos_vigentes = @contratos_vigentes.count
    @num_contratos_vencidos = @contratos_vencidos.count
    @total_contratos = Contrato.count
    @valor_total_contratos = Contrato.sum(:valor_contratacao)
    @total_contratos_semana = Contrato.where(created_at: 1.week.ago..Time.now).sum(:valor_contratacao)
    @contratos_criados_hoje = Contrato.where("created_at >= ?", Time.zone.today.beginning_of_day).count

    contratos_por_fornecedor_ids = Contrato.group(:fornecedor_id).count
    @contratos_por_fornecedor = {}

    contratos_por_fornecedor_ids.each do |fornecedor_id, count|
      fornecedor_nome = Fornecedor.find(fornecedor_id).nome
      @contratos_por_fornecedor[fornecedor_nome] = count
    end

    @dados_contratos_semana = Contrato.all.map { |contrato| [ contrato.created_at.to_date, contrato.valor_contratacao ] }
  end

  def valor_contrato
    @valor_contrato =  Contrato.group(:objeto).count.map do |k, v|
                [ k, Contrato.where(objeto: k).sum(:valor_contratacao) ]
              end
    render json: { valor_contrato: @valor_contrato }
  end
  def emb_contratos_index
    data_atual = Date.current
    data_3_meses = 3.months.from_now.to_date
    data_6_meses = 6.months.from_now.to_date

    @contratos_6_a_3_meses = Contrato.where(
      "data_vencimento > ? AND data_vencimento <= ?",
      data_3_meses, data_6_meses
    )

    @contratos_3_meses = Contrato.where(
      "data_vencimento > ? AND data_vencimento <= ?",
      data_atual, data_3_meses
    )

    @contratos_vigentes = Contrato.where(status: :em_vigor)
    @valor_contratos_vigentes = @contratos_vigentes.sum(:valor_contratacao)

    @contratos_vencidos = Contrato.where("data_vencimento <= ?", data_atual)
    @contratos_a_vencer = Contrato.where("data_vencimento > ?", data_atual).order(:data_vencimento)
    @contratos_encerrados = @contratos_vencidos.order(:data_vencimento)

    @num_contratos_6_a_3_meses = @contratos_6_a_3_meses.count
    @num_contratos_3_meses = @contratos_3_meses.count
    @num_contratos_vigentes = @contratos_vigentes.count
    @num_contratos_vencidos = @contratos_vencidos.count
    @total_contratos = Contrato.count
    @valor_total_contratos = Contrato.sum(:valor_contratacao)
    @total_contratos_semana = Contrato.where(created_at: 1.week.ago..Time.now).sum(:valor_contratacao)
    @contratos_criados_hoje = Contrato.where("created_at >= ?", Time.zone.today.beginning_of_day).count

    @dados_contratos_semana = Contrato.all.map { |contrato| [ contrato.created_at.to_date, contrato.valor_contratacao ] }

    CorsService.new.allow_all(response)
    render "index", layout: "embed"
  end
end
