class RenameCupTypeToEntryKind < ActiveRecord::Migration[8.1]
  def change
    rename_column :logbooks, :cup_type, :entry_kind
  end
end
