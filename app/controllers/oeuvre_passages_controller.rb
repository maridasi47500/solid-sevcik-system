class OeuvrePassagesController < ApplicationController
  before_action :set_oeuvre_passage, only: %i[ show edit update destroy ]

  # GET /oeuvres_passages or /oeuvres_passages.json
  def index
    @oeuvres_passages = OeuvrePassage.all
  end

  # GET /oeuvres_passages/1 or /oeuvres_passages/1.json
  def show
  end

  # GET /oeuvres_passages/new
  def new
    @oeuvre_passage = OeuvrePassage.new
  end

  # GET /oeuvres_passages/1/edit
  def edit
  end

  # POST /oeuvres_passages or /oeuvres_passages.json
  def create
    @oeuvre_passage = OeuvrePassage.new(oeuvre_passage_params)

    respond_to do |format|
      if @oeuvre_passage.save
        format.html { redirect_to @oeuvre_passage, notice: "Oeuvre passage was successfully created." }
        format.json { render :show, status: :created, location: @oeuvre_passage }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @oeuvre_passage.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /oeuvres_passages/1 or /oeuvres_passages/1.json
  def update
    respond_to do |format|
      if @oeuvre_passage.update(oeuvre_passage_params)
        format.html { redirect_to @oeuvre_passage, notice: "Oeuvre passage was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @oeuvre_passage }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @oeuvre_passage.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /oeuvres_passages/1 or /oeuvres_passages/1.json
  def destroy
    @oeuvre_passage.destroy!

    respond_to do |format|
      format.html { redirect_to oeuvres_passages_path, notice: "Oeuvre passage was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_oeuvre_passage
      @oeuvre_passage = OeuvrePassage.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def oeuvre_passage_params
      params.expect(oeuvre_passage: [ :opus_analyse, :oeuvre_titre, :passage_ref, :categorie_technique, :lilypond_extrait, :notes_analyse ])
    end
end
