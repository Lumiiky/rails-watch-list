class CreateMovies < ActiveRecord::Migration[8.1]
  def change
    create_table :movies do |t|
      t.string :title
      t.text :overview
      t.string :poster_url
      t.float :rating
      t.references :bookmark, null: false, foreign_key: true

      t.timestamps
    end
  end
end
