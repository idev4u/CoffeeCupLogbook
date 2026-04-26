class CreateEntryDefinitions < ActiveRecord::Migration[8.1]
  def change
    create_table :entry_definitions do |t|
      t.string :name, null: false
      t.string :entry_kind, null: false
      t.integer :package_size_grams
      t.boolean :active, null: false, default: true
      t.integer :sort_order, null: false, default: 0

      t.timestamps
    end

    add_index :entry_definitions, :entry_kind
    add_index :entry_definitions, [:active, :sort_order]
  end
end
