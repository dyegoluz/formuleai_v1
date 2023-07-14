class Question
    include Nerdify::Model
    orm :mongoid

    action :show, only: %w(index), on: :member, remote: true, modal: true
    action :new, only: %w(index), on: :collection, remote: true, modal: true, create: {remote: true, modal: true}
    action :edit, only: %w(index show), on: :member, remote: true, modal: true, update: {remote: true, modal: true}
    action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete, remote: true, modal: true
    
    associations do
        belongs_to :anamnesis_form, optional: true
        has_and_belongs_to_many :answers
    end
    
    fieldset :question, panel: false, title: false do
        field :type, type: :select, inclusion: %w(short long radio check boolean)
        field :name
        field :description
        #field :obs?, depends_on: "type == 'short' || type == 'long' || type == 'radio' ||  type == 'according' || type == 'check' || type == 'stars' || type == 'boolean' || type == 'number' || type == 'phone' || type == 'email'"
        #field :photos?, depends_on: "type == 'short' || type == 'long' || type == 'radio' ||  type == 'according' || type == 'check' || type == 'stars' || type == 'boolean' || type == 'number' || type == 'phone' || type == 'email'"

        #field :awnsers, type: :select, multiple: true, tags: true, default: [], depends_on: "type == 'radio' || type == 'check'"
        field :answer_names, type: :select, collection: "Answer", multiple: true, tags: true, value: :name, depends_on: "type == 'radio' || type == 'check'"
    end

    list type: :table, thead: true, panel: false ,options: "dropdown", default: true, actions: "dropdown" do
        add :name
        add :type_name
        add :description_text
        add :span_options
    end

    before_save :set_answers
    def set_answers
        a_ids = []
        if self.answer_names.present?
            self.answer_names.delete("")
            self.answer_names.delete(nil)
            self.answer_names.each do |a| 
                if a.present?
                    begin
                        a_ids << Answer.where(name:  a).first.id
                    rescue
                        a_ids << Answer.create(name: a, question_id: self.id).id
                    end
                end
            end        
            self.answer_ids = a_ids
        end
    end

    #after_save :normalize_tags
    #def normalize_tags
    #    if answer_names.present?
    #        answer.each{|a| a.question_id = self.id; a.save(validate: false);}
    #    end
    #end

    def description_text
        description
    end

    def type_name
        I18n.t("admin/settings/anamnesis_forms/questions.fields.type.options.#{type}")
    end

    def span_options
        answers.map{|op| "<span class='label label-default'>#{op.name}</span>" }.join(" ").html_safe if answers
    end
end