class LudziesController < ApplicationController
  before_action :set_ludzy, only: %i[ show edit update destroy ]

  # GET /ludzies or /ludzies.json
  def index
    @ludzies = Ludzie.all
  end

  # GET /ludzies/1 or /ludzies/1.json
  def show
def show
  @ludzie = @ludzy
end
  end

  # GET /ludzies/new
  def new
    @ludzy = Ludzie.new
  end

  # GET /ludzies/1/edit
  def edit
  end

  # POST /ludzies or /ludzies.json
 def create
  @czlowiek = Ludzie.new(ludzy_params) # to teraz działa
  if @czlowiek.save
    redirect_to @czlowiek
  else
    render :new
  end
end



  # PATCH/PUT /ludzies/1 or /ludzies/1.json
  def update
    respond_to do |format|
      if @ludzy.update(ludzy_params)
        format.html { redirect_to @ludzy, notice: "Ludzie was successfully updated." }
        format.json { render :show, status: :ok, location: @ludzy }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @ludzy.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /ludzies/1 or /ludzies/1.json
  def destroy
    @ludzy.destroy!

    respond_to do |format|
      format.html { redirect_to ludzies_path, status: :see_other, notice: "Ludzie was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_ludzy
  @ludzy = Ludzie.find(params[:id])
    end


    # Only allow a list of trusted parameters through.
    def ludzy_params
params.require(:ludzie).permit(:imie, :nazwisko, :wiek, :opis)
    end
end
