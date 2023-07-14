class AnamnesisForm
  include Nerdify::Model
  orm :mongoid
  
  action :show, only: %w(index), on: :member
  action :new, only: %w(index), on: :collection
  action :edit, only: %w(index show), on: :member
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete

  associations do
    has_many :questions
  end

  fieldset :anamnesis_form do
    field :name, presence: true
    field :description, type: :html
  end

  fieldset :questions, if: "params[:action] == 'show'" do
    embed :questions, add: true, remove: true, show: :list, white_screen: true
    partial :add_question
  end

  list type: :table, clickable_item: true, thead: true, panel: true, paginate: true, paginate_per: 20, actions: "dropdown", default: true do
    add :name
    #add :description
    add :questions_count
    add :answers_count
  end

  filters submit_on_change: true do
    add :search, type: :search, keywords: %w(name)
  end

  def answers_count
    "0 resposta(s)"
  end

  def questions_count
    "#{questions.count} pergunta(s)"
  end
end