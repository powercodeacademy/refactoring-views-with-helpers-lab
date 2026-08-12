class Song < ApplicationRecord
  belongs_to :artist, optional: true

  def artist_name
    @artist_name ||= artist.name if artist
  end

  def artist_name=(name)
    self.artist = Artist.find_or_create_by(name: name) if name.present?
  end
end
