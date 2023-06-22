// This is a manifest file that'll be compiled into application.js, which will include all the files
// listed below.
//
// Any JavaScript/Coffee file within this directory, lib/assets/javascripts, or any plugin's
// vendor/assets/javascripts directory can be referenced here using a relative path.
//
// It's not advisable to add code directly here, but if you do, it'll appear at the bottom of the
// compiled file. JavaScript code in this file should be added after the last require_* statement.
//
// Read Sprockets README (https://github.com/rails/sprockets#sprockets-directives) for details
// about supported directives.
//
//= require moment 
//= require fullcalendar
//= require fullcalendar/locale-all


$(document).on('DOMNodeInserted', function(e) {
    if ( $(e.target).hasClass('attachment-page-load') ) {
      console.log("PASSOU AQUI2");
       pageLoad();
    }
  });
  
  
  
  Dropzone.options.dropzoneForm = {
    acceptedFiles: "application/pdf",
    success: function(file, data){
      console.log("SUCESS!", file, data);
      if (file.previewElement) {
  
        console.log(data);
  
        var preview = $(file.previewElement);
        preview.attr("id", "attachment-"+data.attachment.id);
        preview.addClass("dz-success");
        preview.append('<a class="btn btn-danger attachment-remove" data-confirm="Tem certeza que deseja excluir este anexo?" data-method="delete" data-remote="true" href="/attachments/'+data.attachment.id+'">x</a>');
  
        
        var select_field = $('<select class="attachment-type" attachment-id="'+data.attachment.id+'"></select>');
    
        
        for(var i=0; i<data.attachment_types.length; i++){
          if (data.attachment_types[i].id == data.attachment.attachment_type_id){
            select_field.append("<option value='"+data.attachment_types[i].id+"' selected>"+data.attachment_types[i].name+"</option>");
          } else {
            select_field.append("<option value='"+data.attachment_types[i].id+"'>"+data.attachment_types[i].name+"</option>");
          }
        }
  
        console.log("passou aqui XXXDDD");
  
        select_field.on("change", function(e){
          var attachment_id = $(this).attr("attachment-id");
          var value = $(this).val();
          $.ajax({
          url: '/attachments/'+attachment_id+'',
          method: "PUT",
          data: {
              attachment: {
              attachment_type_id: value
              }
          }
          }).done(function(e){
  
          });
        });
  
        preview.find(".dz-filename").append(select_field);
  
        return file.previewElement.classList.add("dz-success");
      }
    }
  }
  
  
  
  
  
  
  
  
  
  
  
  
  Dropzone.options.dropzoneGeneralAttachmentForm = {
    acceptedFiles: "application/pdf",
    success: function(file, data){
      console.log("SUCESS!", file, data);
      if (file.previewElement) {
  
        console.log(data);
  
        var preview = $(file.previewElement);
        preview.attr("id", "attachment-"+data.attachment.id);
        preview.addClass("dz-success");
        preview.append('<a class="btn btn-danger attachment-remove" data-confirm="Tem certeza que deseja excluir este anexo?" data-method="delete" data-remote="true" href="/admin/registrations/customers/'+data.attachment.customer_id+'/general_attachments/'+data.attachment.id+'">x</a>');
  
        var customer_id = data.attachment.customer_id;
  
        var submit_on_change = function(){
          var attachment_id = $(this).attr("attachment-id");
          var value = $(this).val();
          var id = $(this).attr("id");
  
          var data = {};
          data[id.replace("general_attachment_", "")] = value;
  
          console.log(data);
  
          $.ajax({
          url: '/admin/registrations/customers/'+customer_id+'/general_attachments/'+attachment_id+'',
          method: "PUT",
          data: {
              general_attachment: data
          }
          }).done(function(e){
  
          });
        }
        
        var select_field = $('<select name="general_attachment[part_group_id]" id="general_attachment_part_group_id" class="attachment-part-group" attachment-id="'+data.attachment.id+'"></select>');
        select_field.append("<option>Selecione o Grupo</option>");
        for(var i=0; i<data.part_groups.length; i++){
          if (data.part_groups[i].id == data.attachment.part_group_id){
            select_field.append("<option value='"+data.part_groups[i].id+"' selected>"+data.part_groups[i].name+"</option>");
          } else {
            select_field.append("<option value='"+data.part_groups[i].id+"'>"+data.part_groups[i].name+"</option>");
          }
        }
  
        var select2_field = $('<select name="general_attachment[part_id]" id="general_attachment_part_id" class="attachment-part" attachment-id="'+data.attachment.id+'" data-populate-by="part_group_id" data-populate-route="/parts.json" data-populate-param="part_group_id" data-label="name" data-value="id" placeholder="Todas as Partes do Grupo" data-populate-limit=".attachment-page-load"></select>');
        select2_field.append("<option value=''>Todas as Partes do Grupo</option>");
        for(var i=0; i<data.parts.length; i++){
          if (data.parts[i].id == data.attachment.part_id){
            select2_field.append("<option value='"+data.parts[i].id+"' selected>"+data.parts[i].name+"</option>");
          } else {
            select2_field.append("<option value='"+data.parts[i].id+"'>"+data.parts[i].name+"</option>");
          }
        }
  
        console.log("passou aqui XXXDDD");
  
        select_field.on("change", submit_on_change);
        select2_field.on("change", submit_on_change);
  
        var right_div = $("<div class='attachment-page-load pull-right'></div>");
        right_div.append(select_field).append(select2_field);
  
        preview.find(".dz-filename").append(right_div);
        
        return file.previewElement.classList.add("dz-success");
      }
    }
  }
  
  
  
  
  
  
  
  $(document).ready(function(e){
    
    $(document).ajaxComplete(function(e, x, y){
      console.log(y.url);
      if (y.url.match(/tools\/by_cnj/)){
        var options = $('#petition_process_tool_id').find("option[value!='']");
        if (options.length == 1){
          $('#petition_process_tool_id').val($(options[0]).val()).trigger("change");
        }
      }
    }); 
  
  
  });