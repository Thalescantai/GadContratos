class PregaosController < ApplicationController
  before_action :set_pregao, only: %i[ show edit update destroy ]

  # GET /pregaos or /pregaos.json
  def index
    @pregaos = Pregao.all
  end

  # GET /pregaos/1 or /pregaos/1.json
  def show
  end

  # GET /pregaos/new
  def new
    @pregao = Pregao.new
  end

  # GET /pregaos/1/edit
  def edit
  end

  # POST /pregaos or /pregaos.json
  def create
    @pregao = Pregao.new(pregao_params)

    respond_to do |format|
      if @pregao.save
        format.html { redirect_to @pregao, notice: "Pregao was successfully created." }
        format.json { render :show, status: :created, location: @pregao }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @pregao.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /pregaos/1 or /pregaos/1.json
  def update
    respond_to do |format|
      if @pregao.update(pregao_params)
        format.html { redirect_to @pregao, notice: "Pregao was successfully updated." }
        format.json { render :show, status: :ok, location: @pregao }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @pregao.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /pregaos/1 or /pregaos/1.json
  def destroy
    @pregao.destroy!

    respond_to do |format|
      format.html { redirect_to pregaos_path, status: :see_other, notice: "Pregao was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_pregao
      @pregao = Pregao.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def pregao_params
      params.require(:pregao).permit(:numero, :ano, :tipo_registro_preco, :ata_registro_preco)
    end
end
