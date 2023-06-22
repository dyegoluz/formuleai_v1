class Panel::Patients::AnamnesisReportsController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate User
  layout "panel"
end