class CreateCountries < ActiveRecord::Migration[7.2]
  def change
    create_table :countries do |t|
      t.string :name
      t.string :region
      t.integer :population
      t.float :latitude
      t.float :longitude

      t.timestamps
    end
  end
end
