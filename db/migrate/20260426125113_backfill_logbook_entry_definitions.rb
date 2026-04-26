class BackfillLogbookEntryDefinitions < ActiveRecord::Migration[8.1]
  class EntryDefinition < ApplicationRecord
    self.table_name = "entry_definitions"
  end

  class Logbook < ApplicationRecord
    self.table_name = "logbooks"
  end

  def up
    coffee = upsert_definition(name: "Coffee", entry_kind: "cup", package_size_grams: nil, sort_order: 10)
    upsert_definition(name: "Americano", entry_kind: "cup", package_size_grams: nil, sort_order: 20)
    upsert_definition(name: "Lungo", entry_kind: "cup", package_size_grams: nil, sort_order: 30)
    upsert_definition(name: "Espresso doppio", entry_kind: "cup", package_size_grams: nil, sort_order: 40)
    plauen_1000 = upsert_definition(name: "Plauen Gold", entry_kind: "package", package_size_grams: 1000, sort_order: 100)
    plauen = upsert_definition(name: "Plauen Gold", entry_kind: "package", package_size_grams: 500, sort_order: 110)
    probe = upsert_definition(name: "Probe Paket", entry_kind: "package", package_size_grams: 250, sort_order: 120)


    Logbook.where(entry_kind: "Coffee").update_all(entry_definition_id: coffee.id)
    Logbook.where(entry_kind: "Plauen Gold Package").update_all(entry_definition_id: plauen.id)
    Logbook.where(entry_kind: "Probe Package").update_all(entry_definition_id: probe.id)
  end

  def down
    Logbook.where(entry_kind: ["Coffee", "Plauen Gold Package", "Probe Package"])
      .update_all(entry_definition_id: nil)
  end

  private

  def upsert_definition(attrs)
    definition = EntryDefinition.find_or_initialize_by(
      name: attrs[:name],
      entry_kind: attrs[:entry_kind],
      package_size_grams: attrs[:package_size_grams]
    )
    definition.assign_attributes(attrs.merge(active: true))
    definition.save!
    definition
  end
end
