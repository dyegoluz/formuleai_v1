class Plan
  include Nerdify::Model
  orm :mongoid

  action :show, only: %w(index), on: :member, remote: true, modal: true
  action :new, only: %w(index), on: :collection, remote: true, modal: true, create: {remote: true, modal: true}
  action :edit, only: %w(index show), on: :member,remote: true, modal: true, update: {remote: true, modal: true}
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete,remote: true, modal: true

  associations do
    has_many :accounts
  end

  fieldset :plan, panel: false do
      field :name
      field :description
      field :price, type: :money
  end

  fieldset :limitations, panel: false do
    field :users, type: :number
  end

  list type: :table,clickable_item: true, thead: true, panel: true, actions: "dropdown", default: true do
      add :name
      add :price
      add :account_count
  end

  def account_count
    "#{accounts.count} conta(s) vinculada(s)"
  end

  filters submit_on_change: true do
      add :search, type: :search, keywords: %w(name)
  end
end