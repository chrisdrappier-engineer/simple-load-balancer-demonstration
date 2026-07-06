require_relative "boot"

require "rails"
require "action_controller/railtie"
require "socket"

module Worker
  class Application < Rails::Application
    config.load_defaults 8.1
    config.api_only = true
    config.eager_load = ENV["RAILS_ENV"] == "production"
    config.hosts.clear
    config.logger = Logger.new($stdout)
  end
end
