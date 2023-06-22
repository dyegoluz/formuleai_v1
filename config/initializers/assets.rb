# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = '1.0'

# Add additional assets to the asset load path.
# Rails.application.config.assets.paths << Emoji.images_path
# Add Yarn node_modules folder to the asset load path.
Rails.application.config.assets.paths << Rails.root.join('node_modules')

# Precompile additional assets.
# application.js, application.css, and all non-JS/CSS in the app/assets
# folder are already added.
# Rails.application.config.assets.precompile += %w( admin.js admin.css )
Rails.application.config.assets.precompile += %w( admin.css admin.js )
#Rails.application.config.assets.precompile += %w( login-illustration.png author-demo.png home-illustration.png )
#Rails.application.config.assets.precompile += %w( positive-home.svg home-icon.png home-icon-active.png authors-icon.png authors-icon-active.png books-icon.png books-icon-active.png partners-icon.png partners-icon-active.png stocks-icon.png stocks-icon-active.png sales-icon.png sales-icon-active.png payments-icon.png payments-icon-active.png settings-icon.png settings-icon-active.png ) 
