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

ActiveRecord::Schema[8.1].define(version: 2026_04_15_115111) do
  create_table "games", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "image"
    t.string "name"
    t.datetime "updated_at", null: false
    t.string "url"
  end

  create_table "patch_changes", force: :cascade do |t|
    t.string "change_type"
    t.datetime "created_at", null: false
    t.text "description"
    t.text "description_es"
    t.text "description_nl"
    t.integer "patch_note_id", null: false
    t.datetime "updated_at", null: false
    t.index ["patch_note_id"], name: "index_patch_changes_on_patch_note_id"
  end

  create_table "patch_notes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "headline"
    t.string "headline_es"
    t.string "headline_nl"
    t.string "note_type"
    t.date "release_date"
    t.datetime "updated_at", null: false
    t.string "version"
  end

  create_table "ratings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "game_name"
    t.integer "negative_reviews"
    t.integer "positive_reviews"
    t.datetime "updated_at", null: false
  end

  create_table "scores", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "game_key"
    t.string "player_name"
    t.datetime "updated_at", null: false
    t.integer "value"
  end

  create_table "settings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "site_name"
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "password_digest"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "patch_changes", "patch_notes"
end
