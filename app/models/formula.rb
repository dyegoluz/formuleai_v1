class Formula
  include Nerdify::Model
  orm :mongoid

  action :show, only: %w(index), on: :member
  action :new, only: %w(index), on: :collection
  action :edit, only: %w(index show), on: :member
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete

  associations do
    has_many :formula_compositions, dependent: :destroy
    has_many :diagnostic_compositions, dependent: :destroy
  end
  
  fieldset :formula do
    field :name, presence: true
    field :how_to_use, type: :textarea
    field :manipulated?, default: true
  end

  fieldset :diagnostic_composition do
    embed :diagnostic_compositions, show: :list, add: true, remove: true, allow_destroy: true, remove_size: :tiny
  end

  fieldset :formula_composition, depends_on: "manipulated == true" do
    embed :formula_compositions, show: :list, add: true, remove: true, allow_destroy: true, remove_size: :tiny , remove_class: 'text-danger mt-0 mb-5'
  end

  list type: :table, panel: true,clickable_item: true, thead: true, default: true, paginate: true, paginate_per: 20, actions: "dropdown" do
    add :name
    add :how_to_use
  end

  filters submit_on_change: true do
    add :search, type: :search, keywords: %w(name)
  end

  #before_save :generate_diagnostics
  #def find_or_create_tags
  #  self.diagnostic_names.delete("")
  #  self.diagnostic_names.delete(nil)

    #diagnostic_array = []
    #self.diagnostic_names.each do |dn|
    #  d = Diagnostic.where(permalink: dn.to_s.parameterize).first
    #  if d.present?
    #    diagnostic_array << d
    #  else
    #    diagnostic_array << Diagnostic.create(name: dn)
    #  end
    #end

    #self.diagnostic_names = diagnostic_array.map{|da| da.name}
    #self.diagnostics = diagnostic_array
  #end
end