class ContatoFornecedorsController < ApplicationController
  before_action :set_contato_fornecedor, only: %i[ show edit update destroy ]

  # GET /contato_fornecedors or /contato_fornecedors.json
  def index
    @contato_fornecedors = ContatoFornecedor.all
  end

  # GET /contato_fornecedors/1 or /contato_fornecedors/1.json
  def show
  end

  # GET /contato_fornecedors/new
  def new
    @contato_fornecedor = ContatoFornecedor.new
  end

  # GET /contato_fornecedors/1/edit
  def edit
  end

  # POST /contato_fornecedors or /contato_fornecedors.json
  def create
    @contato_fornecedor = ContatoFornecedor.new(contato_fornecedor_params)

    respond_to do |format|
      if @contato_fornecedor.save
        format.html { redirect_to @contato_fornecedor, notice: "Contato fornecedor was successfully created." }
        format.json { render :show, status: :created, location: @contato_fornecedor }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @contato_fornecedor.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /contato_fornecedors/1 or /contato_fornecedors/1.json
  def update
    respond_to do |format|
      if @contato_fornecedor.update(contato_fornecedor_params)
        format.html { redirect_to @contato_fornecedor, notice: "Contato fornecedor was successfully updated." }
        format.json { render :show, status: :ok, location: @contato_fornecedor }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @contato_fornecedor.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /contato_fornecedors/1 or /contato_fornecedors/1.json
  def destroy
    @contato_fornecedor.destroy!

    respond_to do |format|
      format.html { redirect_to contato_fornecedors_path, status: :see_other, notice: "Contato fornecedor was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_contato_fornecedor
      @contato_fornecedor = ContatoFornecedor.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def contato_fornecedor_params
      params.require(:contato_fornecedor).permit(:nome, :email, :telefone, :contrato_id)
    end
end
