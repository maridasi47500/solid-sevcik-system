class CreateOeuvresPassages < ActiveRecord::Migration[8.1]
  def change
    create_table :oeuvres_passages do |t|
      t.string :opus_analyse
      t.string :oeuvre_titre
      t.string :passage_ref
      t.string :categorie_technique
      t.text :lilypond_extrait
      t.text :notes_analyse

      t.timestamps
    end
  end
end
