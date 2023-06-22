class Admin::Accounts::UsersController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate Manager
  layout "admin"
end