class UniversitiesController < ApplicationController
  def index
    @universities = University.page(params[:page]).per(10)
  end

  def show
  end
end
