# ActionMailer::Base.smtp_settings = {
#   :address              => ENV['MAILER_ADDRESS'],
#   :port                 => ENV['MAILER_PORT'],
#   :domain               => ENV['MAILER_DOMAIN'],
#   :user_name            => ENV['MAILER_USERNAME'],
#   :password             => ENV['MAILER_PASSWORD'],
#   :authentication       => ENV['MAILER_AUTHENTICATION'],
#   :enable_starttls_auto => ENV['MAILER_ENABLE_STARTTLS_AUTO']
# }

ActionMailer::Base.smtp_settings = {
  address:              'smtp.gmail.com',
  port:                 587,
  domain:               'gmail.com',
  user_name:            'testes@socionerd.com.br',
  password:             'sn-testes',
  authentication:       'plain',
  enable_starttls_auto: true
}