# config/routes.rb

require "sidekiq"
require "sidekiq/web"
Rails.application.routes.draw do

  get "up" => "rails/health#show", as: :rails_health_check


  # Sidekiq Login Protection
  Sidekiq::Web.use Rack::Auth::Basic do |username, password|
    ActiveSupport::SecurityUtils.secure_compare(
      username,
      "admin"
    ) &
    ActiveSupport::SecurityUtils.secure_compare(
      password,
      "admin"
    )
  end


  mount Sidekiq::Web => "/sidekiq"


  # AI Chat
  # post "/chat", to: "chats#create"


  # root "chats#index"

  root "chats#index"

  post "/chat",
  to: "chats#create"

end