require "json"
require "open-uri"

puts "Cleaning the database..."
Bookmark.destroy_all
List.destroy_all
Movie.destroy_all

puts "Fetching top rated movies from TMDB..."
url = "https://tmdb.lewagon.com/movie/top_rated"
movies = JSON.parse(URI.open(url).read)["results"]

movies.each do |movie|
  Movie.create!(
    title: movie["title"],
    overview: movie["overview"],
    poster_url: "https://image.tmdb.org/t/p/w500#{movie['poster_path']}",
    rating: movie["vote_average"]
  )
end

puts "Done! #{Movie.count} movies."
