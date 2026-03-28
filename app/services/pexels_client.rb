# app/services/pexels_client.rb
class PexelsClient
  include HTTParty
  base_uri "https://api.pexels.com/v1"

  def initialize
    @headers = {
      "Authorization" => ENV["PEXELS_API_KEY"] # ⚡ keep it secret!
    }
  end

  def get_collection_photos(collection_id)
    self.class.get("/collections/#{collection_id}/photos", headers: @headers)
  end
end
