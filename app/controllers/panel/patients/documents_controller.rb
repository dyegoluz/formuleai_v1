class Panel::Patients::DocumentsController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate User
  layout "panel"
end