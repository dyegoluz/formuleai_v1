class Admin::Settings::FormulasController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate Manager
  layout "admin"
end