class PassageBlocsLiesController < ApplicationController
  before_action :set_passage_bloc_lie, only: %i[ show edit update destroy ]

  # GET /passage_blocs_lies or /passage_blocs_lies.json
  def index
    @passage_blocs_lies = PassageBlocLie.all
  end

  # GET /passage_blocs_lies/1 or /passage_blocs_lies/1.json
  def show
  end

  # GET /passage_blocs_lies/new
  def new
    @passage_bloc_lie = PassageBlocLie.new
  end

  # GET /passage_blocs_lies/1/edit
  def edit
  end

  # POST /passage_blocs_lies or /passage_blocs_lies.json
  def create
    @passage_bloc_lie = PassageBlocLie.new(passage_bloc_lie_params)

    respond_to do |format|
      if @passage_bloc_lie.save
        format.html { redirect_to @passage_bloc_lie, notice: "Passage bloc lie was successfully created." }
        format.json { render :show, status: :created, location: @passage_bloc_lie }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @passage_bloc_lie.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /passage_blocs_lies/1 or /passage_blocs_lies/1.json
  def update
    respond_to do |format|
      if @passage_bloc_lie.update(passage_bloc_lie_params)
        format.html { redirect_to @passage_bloc_lie, notice: "Passage bloc lie was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @passage_bloc_lie }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @passage_bloc_lie.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /passage_blocs_lies/1 or /passage_blocs_lies/1.json
  def destroy
    @passage_bloc_lie.destroy!

    respond_to do |format|
      format.html { redirect_to passage_blocs_lies_path, notice: "Passage bloc lie was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_passage_bloc_lie
      @passage_bloc_lie = PassageBlocLie.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def passage_bloc_lie_params
      params.expect(passage_bloc_lie: [ :passage_id, :bloc_id, :ordre, :note_adaptation ])
    end
end
