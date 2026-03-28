class StaticPagesController < ApplicationController
  def home
    return unless params[:collection_id].present?

    client = PexelsClient.new
    response = client.collection_media(params[:collection_id], type: "photos")
    @photos = JSON.parse(response.body)["media"]
  rescue StandardError => e
    flash.now[:alert] = "Error fetching photos: #{e.message}"
  end
end
