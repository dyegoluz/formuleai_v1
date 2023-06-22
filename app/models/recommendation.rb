class Recommendation
    include Nerdify::Model
    orm :mongoid

    action :prescribe, only: %w(index), on: :member, route: {controller: "admin/services/prescriptions", action: "new", service_id: "@service.id", recommendation_id: "object.id"}, modal: true, remote: true

    associations do
        belongs_to :formula
        belongs_to :service
        belongs_to :anamnesis_report
    end

    fieldset :recommendation do
        field :percentage, type: :decimal
    end

    list type: :table, thead: true, panel: true, actions: "dropdown", default: true do
        add :formula_info
        add :formula_composition
        add :match_info
    end

    default_scope ->(){ order(percentage: :desc) }

    def formula_info
        "<div class='py-3'><h4 class='m-0'>#{formula.name}</h4><p class='m-0 lh-1'>#{formula.how_to_use}</p></div>".html_safe if formula
    end

    def formula_composition
        compositions = []
        formula.formula_compositions.each do |fc|
            compositions << "<p class='m-1 lh-1'><b>#{fc.medication_name}:</b> #{fc.min} min / #{fc.max} max / #{fc.quantity}#{fc.unity}</p>".html_safe
        end if formula
        "<div class='my-3'>#{formula.manipulated? ? compositions.join("").html_safe : 'Não Manipulado'}</div>".html_safe
    end

    def match_info
        "<h2>#{percentage.round(2)}%</h2>".html_safe
    end
end