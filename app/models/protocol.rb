class Protocol
  include Nerdify::Model
  orm :mongoid

  action :show, only: %w(index), on: :member, remote: true, modal: true
  action :new, only: %w(index), on: :collection, remote: true, modal: true, create: {remote: true, modal: true}
  action :edit, only: %w(index show), on: :member, remote: true, modal: true, update: {remote: true, modal: true}
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete,remote: true, modal: true

  associations do
    has_and_belongs_to_many :formulas
  end
  
  fieldset :protocol, panel: false, title: false do
    field :name, presence: true
    field :description, type: :html
    field :formulas, type: :select, collection: "Formula", multiple: true
  end

  list type: :table, panel: true, thead: true, default: true, paginate: true, paginate_per: 20, actions: "dropdown" do
    add :name
    add :formula_names
  end

  filters submit_on_change: true do
    add :search, type: :search, keywords: %w(name)
  end
  
  before_save :clean_formulas
  def clean_formulas
    self.formula_ids.delete("")
    self.formula_ids.delete(nil)
  end

  def formula_names
    formulas.map{|f| "<span class='label label-default'>#{f.name}</span>"}.join(" ").html_safe
  end
end