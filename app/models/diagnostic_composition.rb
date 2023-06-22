class DiagnosticComposition
  include Nerdify::Model
  orm :mongoid

  associations do
    belongs_to :question, optional: true
    has_and_belongs_to_many :answers
    belongs_to :formula, optional: true
    belongs_to :prescription, optional: true
  end
  
  fieldset :composition, panel: false, title: false do
    field :question, type: :select, collection: "Question", value: :id, show: :name, size: :medium
    field :answers, type: :select, collection: "Answer", multiple: true, populate_by: :question_id, populate_param: :question_id, populate_route: {controller: "/admin/answers", action: "index", format: :json}, label: :name, show: :name, populate_limit: ".fields", size: :medium
  end

  list type: :table, panel: true, thead: true, default: true do
    add :question_name
    add :answers_names
  end

  def question_name
    question.name if question
  end

  def answers_names
    answers.map{|op| "<span class='label label-default'>#{op.name}</span>" }.join(" ").html_safe if answers
  end
end