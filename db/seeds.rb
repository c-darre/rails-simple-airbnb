puts "Nettoyage de la base de données..."
Flat.destroy_all

puts "Création des appartements..."

Flat.create!(
  name: 'Light & Spacious Garden Flat London',
  address: '10 Clifton Gardens London W9 1DT',
  description: 'A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area, large kitchen and a beautiful conservatory',
  price_per_night: 75,
  number_of_guests: 3
)

Flat.create!(
  name: 'Stylish House Close to River Thames',
  address: '5 Queensmill Road London SW6 6JP',
  description: 'Lovely warm, comfortable and stylishly furnished house. Private bedroom and bathroom with shared living areas.',
  price_per_night: 65,
  number_of_guests: 2
)

Flat.create!(
  name: 'St Pancras Clock Tower Guest Suite',
  address: 'Euston Rd London N1C 4QP',
  description: 'A mini apartment within the clock tower apartment at St Pancras Station, with its own en suite bathroom and kitchen and sitting area.',
  price_per_night: 110,
  number_of_guests: 2
)

Flat.create!(
  name: 'Cosy Studio Flat in Central London',
  address: '12 Oxford Street London W1D 1AN',
  description: 'Perfect location for shopping and sightseeing. Compact but has everything you need for a short city break.',
  price_per_night: 90,
  number_of_guests: 1
)

puts "Base de données remplie avec #{Flat.count} appartements !"
