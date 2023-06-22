class Answer
    include Nerdify::Model
    orm :mongoid

    action :show, only: %w(index), on: :member, remote: true, modal: true
    action :new, only: %w(index), on: :collection, remote: true, modal: true, create: {remote: true, modal: true}
    action :edit, only: %w(index show), on: :member, remote: true, modal: true, update: {remote: true, modal: true}
    action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete, remote: true, modal: true
    
    associations do
        belongs_to :question, optional: true
    end
    
    fieldset :answer, panel: false, title: false do
        field :name
    end

    list type: :table, thead: true, panel: false ,options: "dropdown", default: true, actions: "dropdown" do
        add :name
    end
end