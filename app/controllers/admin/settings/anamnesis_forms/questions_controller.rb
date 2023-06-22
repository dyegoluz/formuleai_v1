class Admin::Settings::AnamnesisForms::QuestionsController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate Manager
  layout "admin"
end