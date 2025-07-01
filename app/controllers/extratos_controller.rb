class ExtratosController < ApplicationController
  before_action :set_extrato, only: %i[ show edit update destroy ]

  # GET /extratos or /extratos.json
def index
  if params[:contrato_id].present?
    @contrato = Contrato.find(params[:contrato_id])
    @extratos = @contrato.extratos.order(created_at: :desc)
    @extrato = @contrato.extratos.build   # << ESSENCIAL
  else
    redirect_to contratos_path, alert: "Selecione um contrato para ver os extratos."
  end
end



  # GET /extratos/1 or /extratos/1.json
  def show
  end

  # GET /extratos/new
  def new
    @extrato = Extrato.new
  end

  # GET /extratos/1/edit
  def edit
  end

  # POST /extratos or /extratos.json
  def create
  @contrato = Contrato.find(params[:contrato_id])
  @extrato = @contrato.extratos.build(extrato_params)

  respond_to do |format|
    if @extrato.save
      format.html { redirect_to contrato_extratos_path(@contrato), notice: "Extrato registrado com sucesso." }
    else
      format.html { redirect_to contrato_extratos_path(@contrato), alert: "Erro ao salvar extrato." }
    end
  end
end




  # PATCH/PUT /extratos/1 or /extratos/1.json
  def update
    respond_to do |format|
      if @extrato.update(extrato_params)
        format.html { redirect_to @extrato, notice: "Extrato was successfully updated." }
        format.json { render :show, status: :ok, location: @extrato }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @extrato.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /extratos/1 or /extratos/1.json
  def destroy
    @extrato.destroy!

    respond_to do |format|
      format.html { redirect_to extratos_path, status: :see_other, notice: "Extrato was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_extrato
      @extrato = Extrato.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def extrato_params
      params.require(:extrato).permit(:contrato_id, :tipo, :valor, :descricao)
    end
end
