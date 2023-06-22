module Nerdify::Model::InstanceMethods
    
    
    def find_or_create_tags
    tag_fields = self.class.nerdify.fieldsets.map{|fieldset| fieldset.fields}.flatten
    tag_fields.delete(nil)
    tag_fields = tag_fields.select{|field| field.options[:tags].present?}
    tag_fields.delete(nil)

    tag_fields.each do |tag_field|
      populate_route =tag_field.options[:populate_route]
      collection = tag_field.options[:collection]
      scope = tag_field.options[:scope]

      if collection.present? && !populate_route
        if scope.present?
          association = collection.classify.constantize.send(scope, self)
        else
          association = collection.classify.constantize.all
        end

        array_values = []
        values = self.send(tag_field.name)
        if values.is_a? Array

          values.each do |value|
            _value = association.where(:name => value).first
            _value ||= association.new(:name => value)
            array_values << _value
          end
          self.send("#{collection.underscore.pluralize}=", array_values) if self.respond_to?("#{collection.underscore.pluralize}=")
        else
          begin
            value = association.find(values)
          rescue
            value = association.find_or_create_by(:name => values)
          end
          self.send("#{collection.underscore}=", value) if self.respond_to?("#{collection.underscore}=")
        end
      end
    end
  end
end