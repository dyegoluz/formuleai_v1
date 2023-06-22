CarrierWave.configure do |config|
  config.fog_credentials = {
    :provider               => 'AWS',
    :aws_access_key_id      => "DO006BFANB2QWY42F38R",
    :aws_secret_access_key  => "55uxbaPWbRzqEXZ/Vy33W/mmZGVsRNho2mnqYTsweyw",
    :region                 => 'sfo3',
    #:host                   => 's3.example.com',
    :endpoint               => 'https://sfo3.digitaloceanspaces.com'
  }
  config.fog_directory  = "socionerd-spaces"
  config.fog_public    = true
end