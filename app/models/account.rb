class Account
  include Nerdify::Model
  orm :mongoid
  
  action :show, only: %w(index), on: :member
  action :new, only: %w(index), on: :collection
  action :edit, only: %w(index show), on: :member
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete

  associations do
    belongs_to :plan
    has_many :users
  end

  fieldset :account do
    field :name, presence: true
    field :cpf_or_cnpj, presence: true, size: :small
    field :phone, presence: true, size: :small
    field :email, presence: true, size: :small
    field :plan, type: :select, collection: "Plan", show: :name,presence: true
    field :description, type: :textarea
    field :actived?

    field :brand, type: :image, media: :left, media_size: :xsmall
  end

  @@states = %w[AC AL AP AM BA CE ES GO MA MT MS MG PA PB PR PE PI RJ RN RS RO RR SC SP SE TO DF]
  fieldset :address do
    field :zip_code, presence: true, viacep: true, presence: true
    field :street, presence: true, size: :large
    field :street_number, type: :text, presence: true, size: :small
    field :state, type: :select, inclusion: @@states, presence: true, translate: false, size: :small
    field :city, presence: true, size: :small
    field :neighborhood, presence: true, size: :small
    field :complement
  end

  fieldset :users, if: "params[:action] == 'show'" do 
    embed :users, show: :list, add: true, remove: true, allow_destroy: true, white_screen: true
    partial :add_user
  end
  
  list type: :table, thead: true, clickable_item: true, panel: true, actions: "dropdown", paginate: true, paginate_per: 20, default: true do
    add :name
    add :plan
    add :cpf_or_cnpj
    add :email
    add :phone
    add :actived?
  end

  filters submit_on_change: true do
    add :search, type: :search, keywords: %w(name)
    add :plan, type: :select, collection: "Plan", show: :name
  end

  scope :actived, ->(){where(actived: true)}
  scope :disabled, ->(){where(:actived.ne => true)}

  def status
    "Ativa"
  end
end