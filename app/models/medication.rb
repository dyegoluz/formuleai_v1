class Medication
    include Nerdify::Model
    orm :mongoid

    action :show, only: %w(index), on: :member
    action :new, only: %w(index), on: :collection
    action :edit, only: %w(index show), on: :member
    action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete

    fieldset :medication do
        field :name
    end

    list type: :table,clickable_item: true, thead: true, panel: true, actions: "dropdown", default: true do
        add :name
    end

    filters submit_on_change: true do
        add :search, type: :search, keywords: %w(name)
    end
end