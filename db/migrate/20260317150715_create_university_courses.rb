class CreateUniversityCourses < ActiveRecord::Migration[7.2]
  def change
    create_table :university_courses do |t|
      t.references :university, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true

      t.timestamps
    end
  end
end
