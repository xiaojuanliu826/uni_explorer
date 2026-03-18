class CountriesController < ApplicationController
  def index
    @countries = Country.page(params[:page]).per(10)
  end

  def show
    @country = Country.find(params[:id])
    if @country.nil?
    redirect_to countries_path, alert: "Country not found."
  end
  end
end
