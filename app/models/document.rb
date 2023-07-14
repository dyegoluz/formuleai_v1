class Document
  include Nerdify::Model
  orm :mongoid
  
  action :show, only: %w(index), on: :member
  action :new, only: %w(index), on: :collection
  action :edit, only: %w(index show), on: :member
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete

  associations do
    has_many :users
  end

  fieldset :proefssion do
    field :name, presence: true, uniqueness: true
    field :template, type: :select, inclusion: %w(template1 template2 etc),translate: false
    field :html
    field :signature?
  end

  list type: :table, clickable_item: true, thead: true, panel: true, actions: "dropdown", default: true do
    add :name
    add :signature?
  end

  filters submit_on_change: true do
    add :search, type: :search, keywords: %w(name)
  end
end