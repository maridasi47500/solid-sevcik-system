# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_05_214308) do
  create_table "catalogue_blocs", force: :cascade do |t|
    t.string "categorie_technique"
    t.string "opus"
    t.string "book"
    t.string "part"
    t.string "texte_no"
    t.string "bloc_no"
    t.string "nom_titre"
    t.text "lilypond_code"
    t.text "notes_pedagogiques"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "oeuvres_passages", force: :cascade do |t|
    t.string "opus_analyse"
    t.string "oeuvre_titre"
    t.string "passage_ref"
    t.string "categorie_technique"
    t.text "lilypond_extrait"
    t.text "notes_analyse"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "passage_blocs_lies", force: :cascade do |t|
    t.integer "passage_id", null: false
    t.integer "bloc_id", null: false
    t.integer "ordre"
    t.text "note_adaptation"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bloc_id"], name: "index_passage_blocs_lies_on_bloc_id"
    t.index ["passage_id"], name: "index_passage_blocs_lies_on_passage_id"
  end

  add_foreign_key "passage_blocs_lies", "blocs"
  add_foreign_key "passage_blocs_lies", "passages"
end
