class Profession
  include Nerdify::Model
  orm :mongoid
  
  action :show, only: %w(index), on: :member, remote: true, modal: true
  action :new, only: %w(index), on: :collection, remote: true, modal: true, create: {remote: true, modal: true}
  action :edit, only: %w(index show), on: :member, remote: true, modal: true, update: {remote: true, modal: true}
  action :destroy, only: %w(index show), on: :member, remote: true, confirm: true, method: :delete

  associations do
    has_many :users
  end

  fieldset :proefssion, panel: false do
    field :name, presence: true, uniqueness: true
  end

  list type: :table,clickable_item: true, thead: true, panel: true, actions: "dropdown", default: true do
    add :name
    add :user_count
  end

  def user_count
    "#{users.count} usuário(s)"
  end
end