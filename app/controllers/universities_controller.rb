class UniversitiesController < ApplicationController
  def index
    if params[:q].present?
    @universities = University.where("name LIKE ?", "%#{params[:q]}%")
  else
    @universities = University.all
  end
    @universities = University.page(params[:page]).per(10)
  end

  def show
  end
end
