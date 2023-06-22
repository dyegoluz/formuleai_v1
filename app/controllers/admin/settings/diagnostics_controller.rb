class Admin::Settings::DiagnosticsController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate Manager
  layout "admin"
end