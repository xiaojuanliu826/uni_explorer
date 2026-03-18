class CountriesController < ApplicationController
  def index
    @countries = Country.page(params[:page]).per(10)
  end

  def show
  end
end
