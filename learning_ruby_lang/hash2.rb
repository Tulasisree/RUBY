area_codes = {
  'gajuwaka'=>'332',
  'nad'=> "313",
  'newyork' =>"212",
  'orlando' => "407"
}

def get_city_names(area_codes)
  puts area_codes.keys
end

def get_area_code(area_codes,key)
  if area_codes.has_key?(key)
    return area_codes[key]
  end
    "enter area from list provided"
end

loop do
  puts "want to lookup areacode based on cityname?(Y/N)"
  a = gets.chomp.downcase
  break if a!="y"
  puts "which city do you want area code for?"
  get_city_names(area_codes)
  puts "Enter your selection"
  city = gets.chomp
  puts get_area_code(area_codes,city)
end

