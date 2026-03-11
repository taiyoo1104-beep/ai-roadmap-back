Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # /api/v1/login というURLでPOSTを受け取れるようにする
      post 'login', to: 'auth#login'
    end
  end
end