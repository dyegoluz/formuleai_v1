class Prescription
  include Nerdify::Model
  orm :mongoid

  action :show, only: %w(index), on: :member,modal: true, remote: true, if: "params[:controller].include?('services')"
  action :new, only: %w(index), on: :collection, modal: true, remote: true, create: {modal: true, remote: true}, if: "params[:controller].include?('services')"
  action :edit, only: %w(index show), on: :member, modal: true, remote: true, update: {modal: true, remote: true}, if: "params[:controller].include?('services')"
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete, remote: true, modal: true, if: "params[:controller].include?('services')"
  action :show_service, only: %w(index), on: :member, route: {controller: "admin/services", action: "show", id: "object.service_id"}, if: "params[:controller].include?('patients')"
  
  associations do
    belongs_to :recommendation, optional: true
    belongs_to :formula, optional: true
    belongs_to :anamnesis_report, optional: true
    belongs_to :user
    belongs_to :patient
    belongs_to :service

    has_many :formula_compositions, dependent: :destroy
    has_many :diagnostic_compositions, dependent: :destroy
  end

  fieldset :formula,panel: false, if: "params[:action] != 'edit' && params[:action] != 'update'" do
    field :recommendation_id, type: :hidden
    field :formula_id, type: :hidden

    field :name, presence: true
    field :how_to_use, type: :textarea
    field :manipulated?, default: true
  end

  fieldset :formula_composition, panel: false, depends_on: "manipulated == true", if: "params[:action] != 'edit' && params[:action] != 'update'" do
    embed :formula_compositions, show: :list, add: true, remove: true, allow_destroy: true, remove_size: :tiny, remove_class: 'text-danger mt-0 mb-5'
  end

  fieldset :update_info,panel: false, title: false, if: "params[:action] != 'new' && params[:action] != 'create'" do
    field :status, type: :select, inclusion: %w(pending success partial_success fail), default: "pending"
    field :percentage, type: :decimal, depends_on: "status == 'partial_success'"
    field :obs, type: :textarea
  end

  #list type: :table, panel: true, thead: true, default: true,  actions: "dropdown" do
  #  add :name
  #  add :how_to_use
  #end

  list type: :table, thead: true, panel: true, actions: "dropdown", default: true do
    add :formula_info
    add :formula_composition_info
    add :formula_creation
    add :match_info
  end

  after_create :update_service
  def update_service
    self.service.return_prescriptions << self
    self.save
  end

  def formula_info
      "<div class='py-3'><h4 class='m-0'>#{formula.name}</h4><p class='m-0 lh-1'>#{formula.how_to_use}</p></div>".html_safe if formula
  end

  def match_info
    mi = []
    mi << "<p><span class='label label-#{status_class} rounded-3'>#{status_name}</span></p>"
    mi << "<p>Percentual de sucesso: #{percentage}%</p>" if status == 'partial_success'
    mi << "<p>Obs: #{obs}%</p>" if obs.present?
    mi.join.html_safe
  end

  def formula_creation
    fc = []
    fc << "<p><b>#{user.name if user}</b></p>"
    fc << "<p>Em #{I18n.l(created_at.to_date)}</p>"
    fc.join.html_safe
  end

  def status_name
    case status
    when 'success'
      'Bem sucedido'
    when 'partial_success'
      'Parcialmente bem sucedido'
    when 'fail'
      'Não apresentou bons resultados'
    else
      'Aguardando retorno'
    end
  end

  def status_class
    case status
    when 'success'
      'primary'
    when 'partial_success'
      'info'
    when 'fail'
      'danger'
    else
      'default'
    end
  end

  def formula_composition_info
      compositions = []
      formula_compositions.each do |fc|
          compositions << "<p class='m-1 lh-1'><b>#{fc.medication_name}:</b> #{fc.min} min / #{fc.max} max / #{fc.quantity}#{fc.unity}</p>".html_safe
      end if formula
      "<div class='my-3'>#{manipulated? ? compositions.join("").html_safe : 'Não Manipulado'}</div>".html_safe
  end

  before_validation :set_data
  def set_data
    self.user = service.user
    self.patient = service.patient
  end

  before_create :generate_formula_and_report
  def generate_formula_and_report
    self.anamnesis_report = self.service.anamnesis_reports.last

    if !self.recommendation
      f = Formula.new
      f.name = self.name
      f.how_to_use = self.how_to_use
      f.manipulated = self.manipulated

      if f.manipulated?
        self.formula_compositions.each do |fc|
          f.formula_compositions << FormulaComposition.new(
            medication_name: fc.medication_name,
            quantity: fc.quantity,
            max: fc.max,
            min: fc.min,
            unity: fc.unity
          )
        end
      end

      self.anamnesis_report.questions.each do |q|
        puts "############################################### #{q}"
        f.diagnostic_compositions << DiagnosticComposition.new(
          question_id: q[0],
          answer_ids: (q[1].kind_of?(Array) ? q[1] : [q[1]])
        ) if q[1].present? 
      end if self.anamnesis_report

      if f.save
        self.formula = f
      end
    end
  end
end