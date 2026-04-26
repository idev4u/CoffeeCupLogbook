class Logbook < ApplicationRecord
  belongs_to :entry_definition, optional: true
  attr_accessor :opened_on, :retroactive

  before_validation :set_package_size_from_type

  scope :with_definition, -> { joins(:entry_definition) }
  scope :cups, -> { with_definition.where(entry_definitions: { entry_kind: "cup" }) }
  scope :packages, -> { with_definition.where(entry_definitions: { entry_kind: "package" }) }


  validates :entry_kind, presence: true, length: { maximum: 100 }
  validates :amount, presence: true, numericality: {
            only_integer: true,
            greater_than: 0,
            less_than_or_equal_to: 10
          }
  validate :package_size_required_for_package

  def definition_name
    entry_definition&.name || entry_kind
  end

  def definition_kind
    entry_definition&.entry_kind || entry_kind
  end

  def package?
    definition_kind == "package" || entry_kind.in?(["Plauen Gold Package", "Probe Package"])
  end

  private

  def package_size_required_for_package
    if entry_kind == "Package" && package_size_grams.blank?
      errors.add(:package_size_grams, "must be set for packages")
    end
  end

  def set_package_size_from_type
    return unless entry_definition

    self.package_size_grams = entry_definition.package_size_grams
  end
end
