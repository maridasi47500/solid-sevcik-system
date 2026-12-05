class CreatePassageBlocsLies < ActiveRecord::Migration[8.1]
  def change
    create_table :passage_blocs_lies do |t|
      t.references :passage, null: false, foreign_key: true
      t.references :bloc, null: false, foreign_key: true
      t.integer :ordre
      t.text :note_adaptation

      t.timestamps
    end
  end
end
