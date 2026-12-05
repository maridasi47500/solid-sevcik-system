json.extract! oeuvre_passage, :id, :opus_analyse, :oeuvre_titre, :passage_ref, :categorie_technique, :lilypond_extrait, :notes_analyse, :created_at, :updated_at
json.url oeuvre_passage_url(oeuvre_passage, format: :json)
