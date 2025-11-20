Rails.application.routes.draw do
  resources :investors do
    member do
      post :calculate_risk
      get  :summary
      get  :performance_30d   # 👈 NEW
    end
  end
end
