class UniversitiesController < ApplicationController
  def index
    @countries = Country.all # 用于 View 里的下拉菜单

  # 1. 基础查询 + 预加载（防止 N+1）
    @universities = University.includes(:country)

  # 2. 叠加名字搜索
    if params[:q].present?
    @universities = @universities.where("universities.name LIKE ?", "%#{params[:q]}%")
    end

  # 3. 叠加国家筛选
    if params[:country_id].present?
    @universities = @universities.where(country_id: params[:country_id])
    end
    @universities = @universities.page(params[:page]).per(10)
  end

  def show
    @university = University.find(params[:id])
  end
end
