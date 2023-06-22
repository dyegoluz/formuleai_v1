class AnamnesisReport
  include Nerdify::Model
  orm :mongoid
  
  action :show, only: %w(index), on: :member, modal: true, remote: true, if: "params[:controller].include?('services')"
  action :new, only: %w(index), on: :collection, modal: true, remote: true, create: { modal: true, remote: true }, if: "params[:controller].include?('services')"
  #action :edit, only: %w(index show), on: :member, modal: true, remote: true, update: { modal: true, remote: true }
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete, remote: true, modal: true, if: "params[:controller].include?('services')"

  action :show_service, only: %w(index), on: :member, route: {controller: "admin/services", action: "show", id: "object.service_id"}, if: "params[:controller].include?('patients')"

  associations do
    #belongs_to :manager
    belongs_to :service
    belongs_to :anamnesis_form
    belongs_to :user
    belongs_to :patient
    has_many :recommendations, dependent: :destroy
  end

  fieldset :anamnesis_report, panel: false do
    field :anamnesis_form, type: :select, collection: "AnamnesisForm", presence: true, show: :name
  end

  fieldset :anamnesis_questions, panel: false do
    partial :anamnesis_questions
  end

  field :questions, type: Hash, default: {}

  list type: :table, thead: true, panel: true, paginate: true, paginate_per: 20, actions: "dropdown", default: true do
    add :name
    add :user_name
    add :created_at_info
  end

  after_create :update_service
  def update_service
    self.service.return_anamnesis_reports << self
    self.save(validate: false)
  end

  def name
    if anamnesis_form
      anamnesis_form.name
    else
      "Formulário de Anamense"
    end
  end
  
  def created_at_info
    I18n.l(created_at.to_date)
  end

  def user_name
    user.name if user
  end

  before_validation :set_data
  def set_data
    self.patient = service.patient
    self.user = service.user
  end

  after_create :formula_suggestions
  def formula_suggestions
    Formula.all.each do |f|
      formula_checks = []
      f.diagnostic_compositions.each do |dg|
        formula_checks << dg.answer_ids.map{|id| id.to_s}.include?(questions[dg.question_id.to_s])
      end
      formula_prcentage = 100.0 * formula_checks.select{|fc| fc == true}.size / formula_checks.size
      Recommendation.create(formula: f, anamnesis_report_id: self.id, service_id: self.service_id, percentage: formula_prcentage)
    end
  end
end