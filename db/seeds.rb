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
# db/seeds.rb

# Clear existing data to avoid duplication errors on re-seeding
TranscriptionsAndArrangement.destroy_all
ItemsAndStudy.destroy_all
Book.destroy_all
Opus.destroy_all
WorkCategory.destroy_all

# 1. Categories
cat_school = WorkCategory.create!(name: 'School')
cat_studies = WorkCategory.create!(name: 'Studies')
cat_piece = WorkCategory.create!(name: 'Piece')

# 2. Opus 1
op1 = Opus.create!(
  opus_id: 'Op.1',
  title: 'School of Violin Technique',
  work_category: cat_school,
  publication_status: 'Published',
  publication_year_start: 1881,
  original_publisher: 'Bosworth & Co.'
)

op1.books.create!([
  { book_number: 1, title: 'Exercises in 1st Position', publication_year: 1881 },
  { book_number: 2, title: 'Exercises in the 2nd, 3rd, 4th, 5th, 6th, and 7th positions', publication_year: 1881 },
  { book_number: 3, title: 'Exercises on the shift combining various positions', publication_year: 1881 },
  { book_number: 4, title: 'Exercises in double, triple, and quadruple stoppings, pizzicato, and harmonics', publication_year: 1881 }
])

# 3. Opus 2 (with Cello Transcriptions)
op2 = Opus.create!(
  opus_id: 'Op.2',
  title: 'School of Bowing Technique (Schule der Bogentechnik)',
  work_category: cat_school,
  publication_status: 'Published',
  publication_year_start: 1894,
  original_publisher: 'Hug (Prague branch)',
  notes: 'Includes alternative German and French titles.'
)

op2.transcriptions_and_arrangements.create!(
  instrument: 'Violoncello',
  arranger: 'L. R. Feuillard',
  publication_year: 1904,
  publisher: 'Bosworth'
)

# 4. Opus 10 (Czech Dances and Airs)
op10 = Opus.create!(
  opus_id: 'Op.10',
  title: '6 Czech Dances and Airs for violin and piano',
  work_category: cat_piece,
  publication_status: 'Published',
  publication_year_start: 1898,
  publication_year_end: 1903,
  original_publisher: 'Bosworth'
)

op10.items_and_studies.create!([
  { item_number: 1, name: 'The girl with blue eyes (Holka modrooka)', dedication: 'J. Kubelík' },
  { item_number: 2, name: 'When I used to come to you', dedication: 'J. Kubelík' },
  { item_number: 6, name: 'Furiant', dedication: 'J. Kubelík' }
])

# 5. Opus 16 (School of Interpretation)
op16 = Opus.create!(
  opus_id: 'Op.16',
  title: 'School of Interpretation for the Violin',
  work_category: cat_school,
  publication_status: 'Published',
  publication_year_start: 1929,
  publication_year_end: 1932,
  original_publisher: 'Oldřich Pazdírek'
)

book1 = op16.books.create!(book_number: 1, title: 'Part 1: Introduction to Solo Playing (1-30)')
book2 = op16.books.create!(book_number: 2, title: 'Part 2: Introduction to Virtuoso Playing (31-45)')

op16.items_and_studies.create!([
  { book: book1, item_number: 1, name: 'Rode: Melody, Concerto No.6, 1st Movement', technical_focus: 'Styles of bowings on eighths' },
  { book: book1, item_number: 3, name: 'Fiorillo: Andante, Etude No.13', technical_focus: 'Shifting of position in various forms' },
  { book: book2, item_number: 40, name: 'Wieniawski: Scherzo-Tarantelle', technical_focus: 'Virtuoso bowing and coordination' }
])

puts "Successfully seeded #{Opus.count} opuses into the database!"

