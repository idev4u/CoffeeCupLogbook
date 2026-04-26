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

ActiveRecord::Schema[8.1].define(version: 2026_04_26_125113) do
  create_table "entry_definitions", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.string "entry_kind", null: false
    t.string "name", null: false
    t.integer "package_size_grams"
    t.integer "sort_order", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["active", "sort_order"], name: "index_entry_definitions_on_active_and_sort_order"
    t.index ["entry_kind"], name: "index_entry_definitions_on_entry_kind"
  end

  create_table "logbooks", force: :cascade do |t|
    t.integer "amount"
    t.datetime "created_at", null: false
    t.integer "entry_definition_id"
    t.string "entry_kind"
    t.integer "package_size_grams"
    t.datetime "updated_at", null: false
    t.index ["entry_definition_id"], name: "index_logbooks_on_entry_definition_id"
  end

  add_foreign_key "logbooks", "entry_definitions"
end
