class CreateCatalogueBlocs < ActiveRecord::Migration[8.1]
  def change
    create_table :catalogue_blocs do |t|
      t.string :categorie_technique
      t.string :opus
      t.string :book
      t.string :part
      t.string :texte_no
      t.string :bloc_no
      t.string :nom_titre
      t.text :lilypond_code
      t.text :notes_pedagogiques

      t.timestamps
    end
  end
end
