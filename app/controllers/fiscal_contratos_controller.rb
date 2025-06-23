class FiscalContratosController < ApplicationController
  before_action :set_fiscal_contrato, only: %i[ show edit update destroy ]

  # GET /fiscal_contratos or /fiscal_contratos.json
  def index
    @fiscal_contratos = FiscalContrato.all
  end

  # GET /fiscal_contratos/1 or /fiscal_contratos/1.json
  def show
  end

  # GET /fiscal_contratos/new
  def new
    @fiscal_contrato = FiscalContrato.new
  end

  # GET /fiscal_contratos/1/edit
  def edit
  end

  # POST /fiscal_contratos or /fiscal_contratos.json
  def create
    @fiscal_contrato = FiscalContrato.new(fiscal_contrato_params)

    respond_to do |format|
      if @fiscal_contrato.save
        format.html { redirect_to @fiscal_contrato, notice: "Fiscal contrato was successfully created." }
        format.json { render :show, status: :created, location: @fiscal_contrato }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @fiscal_contrato.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /fiscal_contratos/1 or /fiscal_contratos/1.json
  def update
    respond_to do |format|
      if @fiscal_contrato.update(fiscal_contrato_params)
        format.html { redirect_to @fiscal_contrato, notice: "Fiscal contrato was successfully updated." }
        format.json { render :show, status: :ok, location: @fiscal_contrato }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @fiscal_contrato.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /fiscal_contratos/1 or /fiscal_contratos/1.json
  def destroy
    @fiscal_contrato.destroy!

    respond_to do |format|
      format.html { redirect_to fiscal_contratos_path, status: :see_other, notice: "Fiscal contrato was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_fiscal_contrato
      @fiscal_contrato = FiscalContrato.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def fiscal_contrato_params
      params.require(:fiscal_contrato).permit(:fiscal, :cpf_fiscal, :setor_fiscal, :fiscal_email, :suplente, :cpf_suplente, :setor_suplente, :email_suplente, :contrato_id)
    end
end
