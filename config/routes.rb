Rails.application.routes.draw do
  # 1. 首页路由：设定为你最核心的列表页
  root "countries#index"

  # 2. 使用 resources 自动生成 index 和 show
  # 这样会自动生成 /countries 和 /countries/:id
  resources :countries, only: [:index, :show]
  resources :universities, only: [:index, :show]
  resources :courses, only: [:index, :show]
  resources :students, only: [:index, :show]

  # 3. 关于页面
  # 修改后 URL 会从 "/pages/about" 变成简洁的 "/about"
  get "about", to: "pages#about", as: :about
end