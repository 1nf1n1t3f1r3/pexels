# app/services/pexels_client.rb
class PexelsClient
  include HTTParty
  base_uri "https://api.pexels.com/v1"

  def initialize
    @headers = {
      "Authorization" => Rails.application.credentials.pexels[:api_key]
    }
  end

  # Get a list of collections (like your curl example)
  def list_collections(per_page: 5, page: 1)
    self.class.get("/collections", headers: @headers, query: { per_page: per_page, page: page })
  end

  # Get media (photos/videos) for a specific collection
  def collection_media(collection_id, type: "photos", page: 1, per_page: 15)
    self.class.get(
      "/collections/#{collection_id}",
      headers: @headers,
      query: { type: type, page: page, per_page: per_page }
    )
  end
end
