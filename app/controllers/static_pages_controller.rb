# app/controllers/static_pages_controller.rb
class StaticPagesController < ApplicationController
  def home
    return unless params[:collection_id].present?

    client = PexelsClient.new
    response = client.get_collection_photos(params[:collection_id])
    @photos = response["photos"]
  rescue StandardError => e
    flash.now[:alert] = "Error fetching photos: #{e.message}"
  end
end
