# db/seeds.rb
Egg.create([
  { species: "Ostrich", image_url: "https://upload.wikimedia.org/wikipedia/commons/5/50/Struthio_camelus_MHNT.ZOO.2010.11.1.1.jpg" },
  { species: "Corn snake", image_url: "https://upload.wikimedia.org/wikipedia/commons/9/9d/Corn_Snake_eggs.jpg" },
  { species: "Velvetbean caterpillar", image_url: "https://upload.wikimedia.org/wikipedia/commons/9/94/Velvetbean_caterpillar%2C_eggs_2014-06-06-14.48.01_ZS_PMax_%2815753693807%29.jpg" }
])

puts "#{Egg.count} eggs created!"