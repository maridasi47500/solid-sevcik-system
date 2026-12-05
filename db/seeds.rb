@x={
  "catalogue_blocs" => [
    {
      "id" => 1,
      "categorie_technique" => "changes_of_position",
      "opus" => "Op. 11",
      "book" => "Book IV",
      "part" => "Part XIII. Change of Position, Transition-Tone",
      "texte_no" => nil,
      "bloc_no" => "1",
      "nom_titre" => "1re -> 2e position (notes de transition)",
      "lilypond_code" => "\\relative c' { \\bar \"||\" a4 b c d \\bar \"||\" }",
      "notes_pedagogiques" => "Mesures d'exemple collées sans numéro affiché, séparées par une double barre pour isoler le démanché."
    },
    {
      "id" => 2,
      "categorie_technique" => "intervals_and_change_of_position",
      "opus" => "Op. 11",
      "book" => "Book IV",
      "part" => "Part XIII. Change of Position, Transition-Tone",
      "texte_no" => nil,
      "bloc_no" => "2",
      "nom_titre" => "2e -> 3e position (notes de transition)",
      "lilypond_code" => "\\relative c' { \\bar \"||\" b4 c d e \\bar \"||\" }",
      "notes_pedagogiques" => "Transition de position avec note de passage intermédiaire."
    },
    {
      "id" => 3,
      "categorie_technique" => "bowing_wrist",
      "opus" => "Op. 2",
      "book" => nil,
      "part" => "Part 1",
      "texte_no" => "No 6",
      "bloc_no" => "39-76",
      "nom_titre" => "Bowing styles with the wrist",
      "lilypond_code" => "\\relative c' { g4 a b c }",
      "notes_pedagogiques" => "Variantes de coups d'archet au poignet sur le texte No 6 (blocs 39 à 76)."
    }
  ],
  "oeuvres_passages" => [
    {
      "id" => 101,
      "opus_analyse" => "Op. 16",
      "oeuvre_titre" => "Vieuxtemps - Sérénade en la majeur",
      "passage_ref" => "Bars between two double bars - changing of position",
      "categorie_technique" => "changes_of_position",
      "lilypond_extrait" => "\\relative c' { \\bar \"||\" a4 cis e a \\bar \"||\" }",
      "notes_analyse" => "Passage répété entre doubles barres avec changements de position rapprochés de la logique de shifting de l'Op. 11."
    }
  ],
  "passage_blocs_lies" => [
    {
      "id" => 501,
      "passage_id" => 101,
      "bloc_id" => 1,
      "ordre" => 1,
      "note_adaptation" => "Travailler d'abord le démanché 1re -> 2e position sur le motif entre doubles barres avant de réintégrer le phrasé de Vieuxtemps."
    }
  ]
}
@x["catalogue_blocs"].each do |x|
CatalogueBloc.find_or_create_by(x)
end
@x["passage_blocs_lies"].each do |x|
PassageBlocLie.find_or_create_by(x)
end
@x["oeuvres_passages"].each do |x|
OeuvrePassage.find_or_create_by(x)
end
