class ImagesController < ApplicationController
  def index
    @images = []   # ✅ ALWAYS initialize

    if params[:query].present?
      @images = UnsplashService.search(params[:query]) || []
    end
  end

  def show
    @image = params
  end
end
