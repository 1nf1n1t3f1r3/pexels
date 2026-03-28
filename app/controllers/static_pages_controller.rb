# app/controllers/static_pages_controller.rb
class StaticPagesController < ApplicationController
  def home
    return unless params[:collection_id].present?

    client = PexelsClient.new
client = PexelsClient.new

photo_response = client.collection_media(params[:collection_id], type: "photos")
video_response = client.collection_media(params[:collection_id], type: "videos")

photos = JSON.parse(photo_response.body)["media"]
videos = JSON.parse(video_response.body)["media"]

media = (photos + videos)

puts "=== RAW MEDIA TYPES ==="
media.each do |m|
  puts m["type"]
end

@items = media.map do |m|
  case m["type"].downcase
  when "photo"
    {
      type: "photo",
      url: m["src"]["large"],
      alt: m["alt"]
    }
  when "video"
    video_file = m["video_files"]&.first

    next unless video_file

    {
      type: "video",
      url: video_file["link"],
      alt: "Pexels video"
    }
  end
end.compact
  rescue StandardError => e
    flash.now[:alert] = "Error fetching media: #{e.message}"
  end
end
