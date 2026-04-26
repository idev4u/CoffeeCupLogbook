class AddEntryDefinitionToLogbooks < ActiveRecord::Migration[8.1]
  def change
    add_reference :logbooks, :entry_definition, foreign_key: true
  end
end
