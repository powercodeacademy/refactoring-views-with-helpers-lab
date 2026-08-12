# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rake db:seed (or created alongside the db with db:setup).
#
# Examples:
#
#   cities = City.create([{ name: 'Chicago' }, { name: 'Copenhagen' }])
#   Mayor.create(name: 'Emanuel', city: cities.first)

artists = [
  {
    name: "Joni Mitchell",
    songs: [
      "A Case of You",
      "Both Sides Now",
      "River"
    ]
  },
  {
    name: "Stevie Wonder",
    songs: [
      "Superstition",
      "Sir Duke",
      "Isn't She Lovely"
    ]
  },
  {
    name: "Fleetwood Mac",
    songs: [
      "Dreams",
      "Go Your Own Way",
      "The Chain"
    ]
  },
  {
    name: "Prince",
    songs: [
      "Purple Rain",
      "When Doves Cry",
      "Kiss"
    ]
  },
  {
    name: "Beyonce",
    songs: [
      "Halo",
      "Formation",
      "Crazy in Love"
    ]
  }
]

artists.each do |artist_data|
  artist = Artist.find_or_create_by!(name: artist_data[:name])

  artist_data[:songs].each do |title|
    Song.find_or_create_by!(
      title: title,
      artist: artist
    )
  end
end