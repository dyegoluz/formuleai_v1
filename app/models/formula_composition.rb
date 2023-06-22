class FormulaComposition
  include Nerdify::Model
  orm :mongoid

  associations do
    belongs_to :medication, optional: true
    belongs_to :formula, optional: true
    belongs_to :prescription, optional: true
  end
  
  fieldset :composition, label: true, panel: false, title: false do
    field :medication_name, type: :select, collection: "Medication", value: :name, tags: true, show: :name
    field :max, type: :decimal, steps: 0.01, size: :xsmall
    field :min, type: :decimal, steps: 0.01, size: :xsmall
    field :quantity, type: :decimal, steps: 0.01, size: :xsmall
    field :unity, size: :xsmall, presence: true
  end

  list type: :table, panel: true, thead: true, default: true do
    add :medication_name
    add :min
    add :max
    add :quantity
    add :unity
  end

  #def medication_name
  #  medication.name if medication
  #end
  
  before_save :set_medication
  def set_medication
    begin
      self.medication_id = Medication.where(name:  medication_name).first.id
    rescue
      begin
        self.medication_id = Medication.find(medication_id).id
      rescue
        self.medication_id = Medication.create(name: medication_name).id
      end
    end
  end
end