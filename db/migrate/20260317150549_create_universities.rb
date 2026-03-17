class CreateUniversities < ActiveRecord::Migration[7.2]
  def change
    create_table :universities do |t|
      t.string :name
      t.string :website
      t.references :country, null: false, foreign_key: true

      t.timestamps
    end
  end
end
