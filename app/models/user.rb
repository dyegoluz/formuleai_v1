class User
  include Nerdify::Model
  orm :mongoid

  acts_as_user :database_authenticatable, :invitable

  action :show, only: %w(index), on: :member,remote: true, modal: true
  action :new, only: %w(index), on: :collection, remote: true, modal: true, create: {remote: true, modal: true}
  action :edit, only: %w(index show), on: :member, remote: true, modal: true, update: {remote: true, modal: true}
  action :destroy, only: %w(index show), on: :member, remote: true, confirm: true, method: :delete,remote: true, modal: true

  associations do
    belongs_to :account
    belongs_to :profession, optional: true
  end
  
  fieldset :user, panel: false do
    field :image, media: :left, media_size: :xsmall
    
    field :name, presence: true
    field :email, presence: true, uniqueness: true, size: :medium
    field :phone, size: :medium
    field :cpf, size: :medium
    field :rg, size: :medium
  end

  fieldset :profile_settings, panel: false do
    field :profile, type: :select, inclusion: %w(medical secretary financial)
    field :profession, type: :select, show: :name, collection: "Profession", depends_on: "profile == 'medical'", presence: true, validate_if: ->(){profile == 'medical'}
    field :admin?
  end

  list type: :table, thead: true, panel: true, actions: "dropdown", default: true do
    add :name
    add :profile_name
    add :profession_name
    add :admin
    add :invitation_sent_at_info
    add :invitation_accepted_at_info
  end

  def invitation_accepted_at_info
    I18n.l(invitation_accepted_at, format: :short) if invitation_accepted_at
  end

  def invitation_sent_at_info
    I18n.l(invitation_sent_at, format: :short) if invitation_sent_at
  end

  def first_name
    self.name.to_s.split(" ").first
  end

  def profile_name
    I18n.t("admin/accounts/users.fields.profile.options.#{profile}")
  end

  def profession_name
    profession.name if profession
  end

  #after_create :invite!

end