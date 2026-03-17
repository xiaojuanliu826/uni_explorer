class Country < ApplicationRecord
  has_many :universities
  has_many :cities
end
