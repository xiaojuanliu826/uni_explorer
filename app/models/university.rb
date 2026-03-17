class University < ApplicationRecord
  belongs_to :country
  has_many :university_courses
  has_many :courses, through: :university_courses
  validates :name, presence: true
  validates :website, presence: true
end
