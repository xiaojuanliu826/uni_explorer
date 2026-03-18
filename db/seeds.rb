# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'net/http'
require 'json'
require 'faker'
require 'open-uri'
puts "Cleaning database..."

Enrollment.destroy_all
UniversityCourse.destroy_all
Student.destroy_all
Course.destroy_all
University.destroy_all
City.destroy_all
Country.destroy_all

puts "Fetching countries..."

url = URI(url = "https://restcountries.com/v3.1/all?fields=name,latlng,capital,region,flags")
response = Net::HTTP.get(url)
countries_data = JSON.parse(response)

countries_data.each do |c|
  puts "Current element class: #{c.class}" # 看看它是 Hash 还是 Array
  puts "Content: #{c.inspect}"
  next if c["name"].nil? || c["latlng"].nil?

  Country.create(
    name: c["name"]["common"],
    region: c["region"],
    population: c["population"],
    latitude: c["latlng"][0],
    longitude: c["latlng"][1]
  )
end

puts "Created #{Country.count} countries"

puts "Fetching and generating universities for ALL countries..."

# 遍历数据库中所有的国家
Country.all.each do |country|
  country_name = country.name
  puts "Processing #{country_name}..."

  begin
    # 1. 尝试从 API 获取真实数据
    url = "http://universities.hipolabs.com/search?country=#{URI.encode_www_form_component(country_name)}"
    response = URI.open(url, read_timeout: 5).read
    api_universities = JSON.parse(response)

    # 2. 如果 API 有数据，取前 5 个；如果没有，进入生成逻辑
    if api_universities.any?
      puts "  -> Found #{api_universities.count} real universities. Importing top 5..."
      api_universities.first(5).each do |uni|
        University.find_or_create_by(name: uni["name"], country: country) do |u|
          u.website = uni["web_pages"]&.first
        end
      end
    else
      # 3. 兜底逻辑：如果 API 没结果，手动为该国家创建 3 所大学
      puts "  -> No API data for #{country_name}. Generating 3 placeholder universities..."
      3.times do |i|
        University.create!(
          name: "#{country_name} International University #{i + 1}",
          country: country,
          website: "https://www.#{country_name.downcase.gsub(' ', '')}-uni-#{i+1}.edu"
        )
      end
    end

    # 稍微休息一下，保护 API 也不让 WSL 卡死
    sleep(0.1)

  rescue => e
    puts "  -> Error processing #{country_name}: #{e.message}. Moving to next..."
    next
  end
end

puts "Success! Total Universities in DB: #{University.count}"

puts "Creating cities..."

Country.limit(20).each do |country|
  3.times do
    City.create(
      name: Faker::Address.city,
      country: country,
      latitude: Faker::Address.latitude,
      longitude: Faker::Address.longitude
    )
  end
end

puts "Created #{City.count} cities"

puts "Creating courses..."

course_names = [
  "Computer Science",
  "Business Administration",
  "Engineering",
  "Mathematics",
  "Psychology",
  "Biology"
]

course_names.each do |name|
  Course.create(
    name: name,
    description: "#{name} course description"
  )
end

puts "Created #{Course.count} courses"

puts "Linking universities and courses..."

University.all.each do |uni|
  Course.all.sample(3).each do |course|
    UniversityCourse.create(
      university: uni,
      course: course
    )
  end
end

puts "Creating students..."

20.times do
  Student.create(
    name: Faker::Name.name,
    email: Faker::Internet.email
  )
end

puts "Created #{Student.count} students"

puts "Enrolling students..."

Student.all.each do |student|
  Course.all.sample(2).each do |course|
    Enrollment.create(
      student: student,
      course: course
    )
  end
end