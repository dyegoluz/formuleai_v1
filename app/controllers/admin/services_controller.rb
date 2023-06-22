class Admin::ServicesController < Nerdify::ApplicationController
  self.menu_position = 5
  authenticate Manager
  layout "admin"

  def criteria
    if params[:action] == 'index' && params[:calendar].present?
      _criteria = {}
      
      model.nerdify.lists.select{|list| list.options[:type] == :calendar}.each do |calendar|
        if _criteria[calendar.options[:start]]
          _criteria[calendar.options[:start]].merge!({"$gte" => params[:start]})
        else
          _criteria[calendar.options[:start]] = {"$gte" => params[:start]}
        end

        if _criteria[calendar.options[:end]]
          _criteria[calendar.options[:end]].merge!({"$lte" => params[:end]})
        else
          _criteria[calendar.options[:end]] = {"$lte" => params[:end]}
        end
      end
      
      puts _criteria, "================================================"
      _criteria
    else
      super
    end
  end

  def after_done
    if params[:from] == 'index'
      redirect_to admin_services_path
    else
      redirect_to admin_service_path(object)
    end
  end
end