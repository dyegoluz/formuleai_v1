class Patient
  include Nerdify::Model
  orm :mongoid

  action :show, only: %w(index), on: :member
  action :new, only: %w(index), on: :collection
  action :edit, only: %w(index show), on: :member
  action :show, only: %w(show), on: :member, target: "_blank", if: "params[:modal]"
  action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete, if: "!object.services.exists?"

  associations do
    has_many :anamnesis_reports
    has_many :medical_records
    has_many :documents
    has_many :prescriptions
    has_many :services
  end

  @@states = %w[AC AL AP AM BA CE ES GO MA MT MS MG PA PB PR PE PI RJ RN RS RO RR SC SP SE TO DF]
    
  
  fieldset :form, title: false, panel: false, if: "params[:action] != 'show' || params[:modal]" do
    fieldset :patient do
      field :avatar, type: :image, label: false, media: :left, media_size: :tiny
      field :name, presence: true
      field :email, size: :medium
      field :phone, size: :medium
      field :cpf, size: :medium
      field :rg, size: :medium
      field :birth_date, size: :medium
      field :civil_status, size: :medium
      field :job
    end

    fieldset :address do
      field :zip_code, presence: true, viacep: true, presence: true
      field :street, presence: true, size: :large
      field :street_number, type: :text, presence: true, size: :small
      field :state, type: :select, inclusion: @@states, presence: true, translate: false, size: :small
      field :city, presence: true, size: :small
      field :neighborhood, presence: true, size: :small
      field :complement
    end
  end

  fieldset :show, tabs: true, if: "params[:action] == 'show' && !params[:modal]" do
    fieldset :patient_info, panel: false, title: false, class: "px-5" do
      fieldset :patient, panel: false do
        field :avatar, type: :image, label: false, media: :left, media_size: :tiny
        field :name, presence: true
        field :email, size: :medium
        field :phone, size: :medium
        field :cpf, size: :medium
        field :rg, size: :medium
        field :birth_date, size: :medium
        field :civil_status, size: :medium
        field :job
      end

      fieldset :address, panel: false do
        field :zip_code, presence: true, viacep: true, presence: true
        field :street, presence: true, size: :large
        field :street_number, type: :text, presence: true, size: :small
        field :state, type: :select, inclusion: @@states, presence: true, translate: false, size: :small
        field :city, presence: true, size: :small
        field :neighborhood, presence: true, size: :small
        field :complement
      end
    end


    fieldset :services, panel: false, title: false, class: "px-5" do
      embed :services, show: :list, white_screen: true
    end

    fieldset :anamnesis, panel: false, title: false, class: "px-5" do
      embed :anamnesis_reports, white_screen: true, show: :list
    end

    fieldset :medical_records, panel: false, title: false, class: "px-5" do
      embed :medical_records, white_screen: true, show: :list
    end

    fieldset :prescriptions, panel: false, title: false, class: "px-5" do
      embed :prescriptions, white_screen: true, show: :list
    end

    fieldset :documents, panel: false, title: false, class: "px-5" do
      embed :documents, white_screen: true, show: :list
    end
  end

  list type: :table, thead: true, panel: true, paginate: true, clickable_item: true, paginate_per: 20, actions: "dropdown", order: %w(all sort_by_name sort_by_created sort_by_updated), types: %w(table gallery), default: true do
    add :avatar_thumb, class: "img-size"
    add :name
    add :email
    add :phone
    add :cpf
  end

  list type: :gallery, grid_size: :tiny, paginate: true, paginate_per: 20, order: %w(all sort_by_name sort_by_created sort_by_updated), types: %w(table gallery) do
    add :avatar_thumb_url, content_for: :thumbnail
    add :name, content_for: :title
  end

  filters submit_on_change: true do
    add :search, type: :search, keywords: %w(name)
    add :cpf, type: :cpf
    add :phone, type: :phone
  end

  scope :sort_by_name, ->(){ order(name: :asc) }
  scope :sort_by_created, ->(){ order(created_at: :desc) }
  scope :sort_by_updated, ->(){ order(updated_at: :desc) }
  scope :sort_by_sales, ->(){ order(sales_count: :desc) }

  def full_name
    "#{name} - #{cpf}"
  end

  def avatar_thumb
    "<img src='#{avatar.thumb.url}'/>".html_safe
  end

  def avatar_thumb_url
    avatar.thumb.url
  end
end