class Admin::Settings::AnamnesisFormsController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate Manager
  layout "admin"
end