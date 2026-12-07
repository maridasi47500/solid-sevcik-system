class CatalogueBlocsController < ApplicationController
  before_action :set_catalogue_bloc, only: %i[ show edit update destroy ] 

  # GET /catalogue_blocs or /catalogue_blocs.json
  def index
    @catalogue_blocs = CatalogueBloc.all
  end

  # GET /catalogue_blocs/1 or /catalogue_blocs/1.json
  def show
  end

  # GET /catalogue_blocs/new
  def new
    @catalogue_bloc = CatalogueBloc.new
  end

  # GET /catalogue_blocs/1/edit
  def edit
  end

  def scanresults
  end
  # POST /catalogue_blocs or /catalogue_blocs.json
  def create
    @catalogue_bloc = CatalogueBloc.new(catalogue_bloc_params)

    respond_to do |format|
      if @catalogue_bloc.save
        #format.html { redirect_to @catalogue_bloc, notice: "Catalogue bloc was successfully created." }
        format.html { render :scanresults, status: :unprocessable_entity }
        #format.json { render :show, status: :created, location: @catalogue_bloc }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @catalogue_bloc.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /catalogue_blocs/1 or /catalogue_blocs/1.json
  def update
    respond_to do |format|
      if @catalogue_bloc.update(catalogue_bloc_params)
        format.html { redirect_to @catalogue_bloc, notice: "Catalogue bloc was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @catalogue_bloc }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @catalogue_bloc.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /catalogue_blocs/1 or /catalogue_blocs/1.json
  def destroy
    @catalogue_bloc.destroy!

    respond_to do |format|
      format.html { redirect_to catalogue_blocs_path, notice: "Catalogue bloc was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_catalogue_bloc
      @catalogue_bloc = CatalogueBloc.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def catalogue_bloc_params
      params.expect(catalogue_bloc: [ :categorie_technique, :opus, :book, :part, :texte_no, :bloc_no, :nom_titre, :lilypond_code, :notes_pedagogiques, :scansevcikbook ])
    end
end
