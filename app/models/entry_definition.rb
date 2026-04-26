class EntryDefinition < ApplicationRecord
  ENTRY_KINDS = %w[cup package].freeze

  has_many :logbooks, dependent: :restrict_with_error

  scope :active, -> { where(active: true) }
  scope :ordered, -> { order(:sort_order, :name) }
  scope :cups, -> { where(entry_kind: "cup") }
  scope :packages, -> { where(entry_kind: "package") }

  validates :name, presence: true, length: { maximum: 100 }
  validates :entry_kind, presence: true, inclusion: { in: ENTRY_KINDS }
  validates :sort_order, numericality: { only_integer: true }
  validates :package_size_grams, absence: true, if: -> { entry_kind == "cup" }
  validates :package_size_grams, presence: true, if: -> { entry_kind == "package" }
end
