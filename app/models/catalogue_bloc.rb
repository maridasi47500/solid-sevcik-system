# app/models/catalogue_bloc.rb
class CatalogueBloc < ApplicationRecord
  self.table_name = "catalogue_blocs"

  has_many :passage_blocs_lies, foreign_key: :bloc_id, dependent: :restrict_with_error
  has_many :oeuvres_passages, through: :passage_blocs_lies, source: :passage
attr_accessor :scansevcikbook
attr_accessor :scanresults

  validates :categorie_technique, :opus, :part, :nom_titre, presence: true
def scansevcikbook=(uploaded_io)
p "HIII"
File.open(Rails.root.join('public', 'uploads', uploaded_io.original_filename), 'wb') do |file|
  file.write(uploaded_io.read)
end
self.scanresults=`python3 scriptscan.py "#{uploaded_io.original_filename}"`

end

  def libelle_menu
    if book.present?
      "#{opus} — #{book} — #{part} — #{nom_titre}"
    else
      details = [
        texte_no.present? ? "Texte #{texte_no}" : nil,
        bloc_no.present? ? "Bloc #{bloc_no}" : nil
      ].compact.join(" — ")

      details.present? ? "#{opus} — #{part} — #{details} : #{nom_titre}" : "#{opus} — #{part} — #{nom_titre}"
    end
  end
end
