class Manager
  include Nerdify::Model
  orm :mongoid

  acts_as_user :database_authenticatable, :invitable

  action :show, only: %w(index), on: :member
  action :new, only: %w(index), on: :collection
  action :edit, only: %w(index show), on: :member
  action :destroy, only: %w(index show), on: :member, remote: true, confirm: true, method: :delete
  
  fieldset :manager do
    field :image, media: :left, media_size: :xsmall
    field :name
    field :email, presence: true, uniqueness: true
  end

  list type: :table, clickable_item: true, thead: true, panel: true, actions: "dropdown", default: true do
    add :name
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

  after_create :invite!

end