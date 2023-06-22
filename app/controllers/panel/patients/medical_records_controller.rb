class Panel::Patients::MedicalRecordsController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate User
  layout "panel"
end