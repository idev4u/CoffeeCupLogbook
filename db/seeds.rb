# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# This is the prefilled default for Coffee types and Coffee Packages. Packages are already in use
# Coffee type will be follow later
[
  { name: "Coffee", entry_kind: "cup", package_size_grams: nil, sort_order: 10 },
  { name: "Americano", entry_kind: "cup", package_size_grams: nil, sort_order: 20 },
  { name: "Lungo", entry_kind: "cup", package_size_grams: nil, sort_order: 30 },
  { name: "Espresso doppio", entry_kind: "cup", package_size_grams: nil, sort_order: 40 },
  { name: "Plauen Gold", entry_kind: "package", package_size_grams: 1000, sort_order: 100 },
  { name: "Plauen Gold", entry_kind: "package", package_size_grams: 500, sort_order: 110 },
  { name: "Probe Paket", entry_kind: "package", package_size_grams: 250, sort_order: 120 },
].each do |attrs|
  EntryDefinition.find_or_initialize_by(
    name: attrs[:name],
    entry_kind: attrs[:entry_kind],
    package_size_grams: attrs[:package_size_grams]
  ).tap do |definition|
    definition.assign_attributes(attrs.merge(active: true))
    definition.save!
  end

  # EntryDefinition.find_or_initialize_by(name: attrs[:name]).tap do |definition|
  #   definition.assign_attributes(attrs.merge(active: true))
  #   definition.save!
  # end
end
