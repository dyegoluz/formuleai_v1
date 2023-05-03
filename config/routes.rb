Rails.application.routes.draw do

  Nerdify::Router.dynamic_routes

  Nerdify::Router.correios_routes
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
