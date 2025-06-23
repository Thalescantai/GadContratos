class ContratosController < ApplicationController
  before_action :set_contrato, only: %i[show edit update destroy duplicar alterar_status]

  # GET /contratos or /contratos.json
  def index
    @contratos = Contrato.all.order(data_vencimento: :asc)
    @pagy, @contratos = pagy(Contrato.all.order(created_at: :desc))
  end

  # GET /contratos/1 or /contratos/1.json
  def show
  end

  # GET /contratos/new
  def new
    @contrato = Contrato.new
    @contrato.build_pregao
    @contrato.itens_contrato.build
    @contrato.contato_fornecedors.build
  end

  # GET /contratos/1/edit
  # GET /contratos/1/edit
  def edit
    @contrato = Contrato.find(params[:id])
    @contrato.build_pregao unless @contrato.pregao
    @contrato.itens_contrato.build if @contrato.itens_contrato.empty?
    @contrato.contato_fornecedors.build if @contrato.contato_fornecedors.empty?
  end

  # POST /contratos or /contratos.json
def create
  @contrato = Contrato.new(contrato_params.except(:fornecedor_id))

  fornecedor_nome = params[:fornecedor_nome].to_s.strip
  fornecedor_cnpj = params[:fornecedor_cnpj].to_s.strip

  if fornecedor_cnpj.present?
    fornecedor = Fornecedor.find_or_create_by(cnpj: fornecedor_cnpj) do |f|
      f.nome = fornecedor_nome.presence || "Fornecedor sem nome"
    end
    @contrato.fornecedor = fornecedor
  end

  respond_to do |format|
    if @contrato.save
      # Cria o fiscal_contrato se qualquer campo for preenchido
      if fiscal_params_present?
        FiscalContrato.create(
          contrato_id: @contrato.id,
          fiscal: params[:fiscal],
          cpf_fiscal: params[:cpf_fiscal],
          setor_fiscal: params[:setor_fiscal],
          fiscal_email: params[:fiscal_email],
          suplente: params[:suplente],
          cpf_suplente: params[:cpf_suplente],
          setor_suplente: params[:setor_suplente],
          email_suplente: params[:email_suplente]
        )
      end

      format.html { redirect_to @contrato, notice: "Contrato criado com sucesso." }
      format.json { render :show, status: :created, location: @contrato }
    else
      format.html { render :new, status: :unprocessable_entity }
      format.json { render json: @contrato.errors, status: :unprocessable_entity }
    end
  end
end



 # PATCH/PUT /contratos/1 or /contratos/1.json
def update
  fornecedor_nome = params[:fornecedor_nome].to_s.strip
  fornecedor_cnpj = params[:fornecedor_cnpj].to_s.strip

  if fornecedor_cnpj.present?
    fornecedor = Fornecedor.find_or_create_by(cnpj: fornecedor_cnpj) do |f|
      f.nome = fornecedor_nome.presence || "Fornecedor sem nome"
    end
    @contrato.fornecedor = fornecedor
  else
    @contrato.fornecedor = nil
  end

  respond_to do |format|
    if @contrato.update(contrato_params.except(:fornecedor_id))
      # Atualiza ou cria fiscal_contrato
      if fiscal_params_present?
        fiscal = @contrato.fiscal_contratos.first_or_initialize
        fiscal.update(
          fiscal: params[:fiscal],
          cpf_fiscal: params[:cpf_fiscal],
          setor_fiscal: params[:setor_fiscal],
          fiscal_email: params[:fiscal_email],
          suplente: params[:suplente],
          cpf_suplente: params[:cpf_suplente],
          setor_suplente: params[:setor_suplente],
          email_suplente: params[:email_suplente]
        )
      end

      format.html { redirect_to @contrato, notice: "Contrato atualizado com sucesso." }
      format.json { render :show, status: :ok, location: @contrato }
    else
      format.html { render :edit, status: :unprocessable_entity }
      format.json { render json: @contrato.errors, status: :unprocessable_entity }
    end
  end
end




  # DELETE /contratos/1 or /contratos/1.json
  def destroy
    @contrato.destroy!

    respond_to do |format|
      format.html { redirect_to contratos_url, notice: "Contrato removido com sucesso.", status: :see_other }
      format.json { head :no_content }
    end
  end

  # GET /contratos/relatorio
  def relatorio
    @contratos = Contrato.all
    respond_to do |format|
      format.html
      format.pdf do
        render pdf: "relatorio_contratos",
               template: "contratos/relatorio",
               formats: [ :html ],
               layout: "pdf"
      end
    end
  end

  # GET /contratos/vencendo
  def vencendo
    @contratos = Contrato.where("data_vencimento BETWEEN ? AND ?",
                               Date.today,
                               30.days.from_now)
                         .order(data_vencimento: :asc)
  end

  # GET /contratos/1/duplicar
  def duplicar
    @contrato = @contrato.dup
    @contrato.numero_identificacao = "CÓPIA - #{@contrato.numero_identificacao}"
    render :new
  end

  # PATCH /contratos/1/alterar_status
  def alterar_status
    if @contrato.update(status: params[:novo_status])
      redirect_to @contrato, notice: "Status atualizado com sucesso."
    else
      redirect_to @contrato, alert: "Não foi possível atualizar o status."
    end
  end

  private

  def set_contrato
    @contrato = Contrato.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to contratos_path, alert: "Contrato não encontrado."
  end
  def fiscal_params_present?
  params[:fiscal].present? || params[:cpf_fiscal].present? || params[:setor_fiscal].present? || params[:fiscal_email].present? ||
  params[:suplente].present? || params[:cpf_suplente].present? || params[:setor_suplente].present? || params[:email_suplente].present?
end


  def contrato_params
  params.require(:contrato).permit(
    :numero_identificacao,
    :objeto,
    :tipo_contrato,
    :numero_sei,
    :unidade_gestora,
    :modalidade_licitacao,
    :interesse_renovar,
    :categoria,
    :assinatura_contrato,
    :duracao_meses,
    :status,
    :data_inicio,
    :data_vencimento,
    :valor_contratacao,
    :fornecedor_id,
    pregao_attributes: [
      :id, :numero, :ano, :tipo_registro_preco, :ata_registro_preco
    ],
    itens_contrato_attributes: [ :id, :item, :quantidade, :valor_unitario, :_destroy ],
     contato_fornecedors_attributes: [ :id, :nome, :email, :telefone, :_destroy ]
  )
  end
end
