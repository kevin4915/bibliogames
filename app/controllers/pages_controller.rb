class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [:home]

  def home
    @platforms = Platform.order(:name)

    if params[:q].present?
      service = IgdbService.new
      @search_results = service.search(params[:q])
    end
  end
end
