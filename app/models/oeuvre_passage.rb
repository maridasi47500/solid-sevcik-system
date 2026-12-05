# app/models/oeuvre_passage.rb
class OeuvrePassage < ApplicationRecord
  self.table_name = "oeuvres_passages"

  has_many :passage_blocs_lies, -> { order(:ordre) }, foreign_key: :passage_id, dependent: :destroy
  has_many :catalogue_blocs, through: :passage_blocs_lies, source: :bloc

  validates :opus_analyse, :oeuvre_titre, :passage_ref, :categorie_technique, presence: true

  def blocs_disponibles_menu
    CatalogueBloc.where(categorie_technique: categorie_technique).order(:opus, :id)
  end
end
