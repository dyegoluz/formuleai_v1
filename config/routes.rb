Rails.application.routes.draw do

  devise_for :users, :managers
  Nerdify::Router.dynamic_routes

  root to: "admin/dashboards#index"
  get "admin" => "admin/dashboards#index"
  get "panel" => "panel/patients#index"
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html

  get "admin/services/:service_id/anamnesis_reports_questions" => "admin/services/anamnesis_reports#questions"
end
