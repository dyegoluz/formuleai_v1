class Admin::Services::PrescriptionsController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate Manager
  layout "admin"

  def new
    super
    if params[:recommendation_id]
      recommendation = Recommendation.find(params[:recommendation_id])
      object.recommendation = recommendation
      object.formula = recommendation.formula
      object.name = object.formula.name
      object.how_to_use = object.formula.how_to_use
      object.manipulated = object.formula.manipulated?

      if object.manipulated?
        fcs = []
        object.formula.formula_compositions.each do |fc|
          object.formula_compositions << FormulaComposition.new(
            medication_name: fc.medication_name,
            quantity: fc.quantity,
            max: fc.max,
            min: fc.min,
            unity: fc.unity
          )
        end
      end
    end
  end
end