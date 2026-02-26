class FixReferences < ActiveRecord::Migration[8.1]
  def change
    remove_column :lists, :bookmark_id
    remove_column :movies, :bookmark_id
    add_reference :bookmarks, :movie, null: false, foreign_key: true
    add_reference :bookmarks, :list, null: false, foreign_key: true
  end
end
