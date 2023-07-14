class Service
  include Nerdify::Model
  orm :mongoid
  
  @@hours = [
    '00:00',
    '01:00',
    '02:00',
    '03:00',
    '04:00',
    '05:00',
    '06:00',
    '07:00',
    '08:00',
    '09:00',
    '10:00',
    '11:00',
    '12:00',
    '13:00',
    '14:00',
    '15:00',
    '16:00',
    '17:00',
    '18:00',
    '19:00',
    '20:00',
    '21:00',
    '22:00',
    '23:00',
    '23:59'
  ]

  

  action :show_service, only: %w(index), on: :member, route: {controller: "admin/services", action: "show", id: "object.id"}, if: "params[:controller].include?('patients')"

  action :show, only: %w(index), on: :member, if: "params[:controller].include?('services')"

  action :show, only: %w(show), on: :member, if: "params[:modal] && params[:controller].include?('services')"

  action :new, only: %w(index), on: :collection, modal: true, remote: true, create: {remote: true, modal: true}, if: "params[:controller].include?('services')"
  action :edit, only: %w(index show), on: :member, modal: true, remote: true, update: {remote: true, modal: true}, if: "params[:controller].include?('services')"
  #action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete, if: "params[:controller].include?('services')"

  action :show_patient, only: %W(show), on: :member, route: {controller: "admin/patients", action: "show", id: "object.patient_id", modal: true}, remote: true, if: "!params[:modal] && params[:controller].include?('services')"
  action :open_service, on: :member, onlye: %w(show), route: {controller: "admin/services", action: "show", id: "object.service_id"}, target: "_blank", if: "params[:controller].include?('services') && object.type == 'return' && object.service_id"
  action :done, on: :member, only: %w(index show),  if: "object.status == 'schedule' && params[:controller].include?('services')"
  

  associations do
    belongs_to :account
    belongs_to :user
    belongs_to :patient

    has_many :anamnesis_reports
    has_many :recommendations
    has_many :medical_records
    has_many :documents
    has_many :prescriptions


    has_and_belongs_to_many :return_anamnesis_reports, class_name: "AnamnesisReport"
    has_and_belongs_to_many :return_recommendations, class_name: "Recommendation"
    has_and_belongs_to_many :return_medical_records, class_name: "MedicalRecord"
    has_and_belongs_to_many :return_documents, class_name: "Document"
    has_and_belongs_to_many :return_prescriptions, class_name: "Prescription"
  end
  
  fieldset :form, title: false, panel: false, if: "params[:action] != 'show' || params[:modal]" do
    fieldset :service, title: false, panel: false do
      field :account, type: :select, collection: "Account", show: :name, if: "current_manager"
      field :user, type: :select, collection: "User", show: :name, presence: true, size: :small
      field :patient, type: :select, collection: "Patient", show: :name, presence: true, size: :small, show: :full_name, label: :full_name
      field :type, type: :select, inclusion: %w(service return), default: 'service', presence: true, size: :small

      field :date, presence: true, size: :small
      field :hours, type: :text, mask: "{{99}}:{{99}}", presence: true, translate: false, size: :small
      field :price, type: :money, size: :small

      field :status, type: :select, inclusion: %w(schedule done canceled), default: 'schedule'

      field :obs, type: :textarea
    end
  end

  fieldset :show, tabs: true, if: "params[:action] == 'show' && !params[:modal]" do
    fieldset :service, panel: false, title: false, class: "px-5" do
      field :account, type: :select, collection: "Account", show: :name, if: "current_manager", size: :small
      field :user, type: :select, collection: "User", show: :name, presence: true, size: :small
      field :patient, type: :select, collection: "Patient", show: :full_name, label: :full_name, presence: true, size: :small

      field :date, presence: true, size: :small
      field :hours, type: :text, mask: "{{99}}:{{99}}", presence: true, translate: false, size: :small
      field :price, type: :money, size: :small

      field :status, type: :select, inclusion: %w(schedule done canceled), default: 'schedule'

      field :obs, type: :textarea
    end

    fieldset :anamnesis, title: false, panel: false, class: "px-5" do
      embed :return_anamnesis_reports, white_screen: true, show: :list
      partial :add_anamnesis_reports
    end

    fieldset :medical_records, title: false ,panel: false, class: "px-5" do
      embed :return_medical_records, white_screen: true, show: :list
      partial :add_medical_records
    end

    fieldset :ai_suggestions, title: false, panel: false, class: "px-5" do
      embed :recommendations, white_screen: true, show: :list
    end

    fieldset :prescriptions, title: false, panel: false, class: "px-5" do
      embed :return_prescriptions, white_screen: true, show: :list
      partial :add_prescriptions
    end

    fieldset :documents, title: false, panel: false, class: "px-5" do
      embed :documents, white_screen: true
    end
  end
  
  list type: :table, clickable_item: true, item_class: :status_class, panel: true, thead: true, paginate: true, paginate_per: 20, actions: "dropdown", types: %w(table calendar), default: true do
    add :date
    add :hours
    add :patient, if: "params[:controller] != 'admin/patients'"
    add :user_name
    add :type_name
    add :status_name
    add :id
  end

  list type: :calendar, panel: true, title: false, filters: false, start: :date, end: :date, action: {modal: true, remote: true}, types: %w(table calendar) do
    add :full_name, in: :title
    add :date, in: :start
    add :date, in: :end
    add :all_day, in: :allDay
    add :status_class_bg, in: :className
    add :click_action, in: :url
  end

  filters submit_on_change: true do
    add :account, type: :select, collection: "Account", size: :tiny
    add :user, type: :select, collection: "User", size: :tiny
    add :patient, type: :select, collection: "Patient", size: :tiny
    add :type, type: :select, inclusion: %w(service return), size: :tiny
    add :status, type: :select, inclusion: %w(schedule done), size: :tiny
    add :date, type: :date, size: :tiny
  end

  default_scope ->(){ order(date: :desc) }

  def user_name
    user.name if user
  end

  def service_id
    s = Service.where(user_id: user_id, patient_id: patient_id, status: 'done').first
    s.id if s
  end

  before_save :set_return_data
  def set_return_data
    if self.type == 'return' && service_id.present?
      self.return_anamnesis_reports = AnamnesisReport.where(service_id: service_id).all
      self.return_prescriptions = Prescription.where(service_id: service_id).all
      self.return_medical_records = MedicalRecord.where(service_id: service_id).all
    end
  end

  def status_name
    case status
    when 'schedule'
      "Agendado"
    when 'done'
      "Realizado"
    when 'canceled'
      "Cancelado"
    end
  end

  def type_name
    case type
    when 'service'
      "Atendimento"
    when 'return'
      "Retorno"
    end
  end

  def name
    if type == 'return'
      "RETORNO: #{patient.name if patient}"
    else
      patient.name if patient
    end
  end

  def as_json(options={})
    {
      _id: _id,
      id: id.to_s,
      end: date,
      start: date,
      title: full_name,
      allDay: true,
      class_name: status_class_bg,
      url: "./services/#{id}"
    }
  end

  def done
    self.status = 'done'
    self.save
  end

  def all_day
    true
  end

  def full_name
    "#{user.name if user}: #{patient.name if patient}"
  end

  def status_class_bg
    case status
    when 'done'
      "bg-success"
    when 'canceled'
      "bg-danger"
    else
      "bg-primary"
    end
  end

  def status_class
    case status
    when 'done'
      "success"
    when 'canceled'
      "danger"
    else
      ""
    end
  end
end