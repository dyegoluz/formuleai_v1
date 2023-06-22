class Admin::Services::AnamnesisReportsController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate Manager
  layout "admin"

  skip_before_action :set_parents, only: [:questions]

  def questions
    @service = Service.find(params[:service_id])
    @anamnesis_form = AnamnesisForm.find(params[:anamnesis_form_id])
    render layout: false
  end

  def object_parameters
    params.require(:anamnesis_report).permit!
  end
end