class MedicalRecord
  include Nerdify::Model
  orm :mongoid

  #action :show, only: %w(index), on: :member, remote: true, modal: true
  action :new, only: %w(index), on: :collection, remote: true, modal: true, create: {remote: true, modal: true}, if: "params[:controller].include?('services')"
  action :edit, only: %w(index show), on: :member,remote: true, modal: true, update: {remote: true, modal: true}, if: "params[:controller].include?('services')"
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete,remote: true, modal: true, if: "params[:controller].include?('services')"

  action :show_service, only: %w(index), on: :member, route: {controller: "admin/services", action: "show", id: "object.service_id"}, if: "params[:controller].include?('patients')"

  associations do
    belongs_to :service
    belongs_to :patient
    belongs_to :user
  end

  fieldset :medication, panel: false, title: false do
      field :name, type: :html
  end

  list type: :table, thead: true, panel: true, actions: "dropdown", default: true do
      add :name_safe
      #add :created_at_locale
  end

  default_scope ->(){ order(created_at: :desc) }

  after_create :update_service
  def update_service
    self.service.return_medical_records << self
    self.save
  end

  before_validation :set_data
  def set_data
    self.patient = self.service.patient if self.service
    self.user = self.service.user if self.service
  end

  def name_safe
    "<h6>#{user.name if user} em #{I18n.l(created_at.to_date)}</h6> #{self.name}".html_safe
  end

  def created_at_locale
    I18n.l(self.created_at, format: :short)
  end
end