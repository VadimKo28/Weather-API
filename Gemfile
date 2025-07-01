source "https://rubygems.org"

gem "rails", "~> 7.2.2", ">= 7.2.2.1"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "tzinfo-data", platforms: %i[ windows jruby ]
gem "bootsnap", require: false
gem "rest-client", "~> 2.1"
gem 'delayed_job_active_record'
gem 'whenever', require: false
gem "redis"
gem "rswag"
gem "rswag-api"
gem "rswag-ui"
gem 'daemons'

group :development, :test do
  gem "oj"
  gem "dry-monads", "~> 1.9"
  gem "dotenv"
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
  gem "rubocop-rspec", require: false
  gem "rspec-rails"
  gem "rswag-specs"
end

group :test do
  gem "vcr"
  gem "webmock"
  gem "climate_control"
end
