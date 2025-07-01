Rails.application.routes.draw do
  resources :fiscal_contratos
  resources :contato_fornecedors
  resources :fornecedors
  resources :pregaos

  # extratos dentro do contrato
  resources :contratos do
    resources :extratos

    collection do
      get :relatorio
      get :vencendo
    end

    member do
      get :duplicar
      patch :alterar_status
    end
  end

  # opcional, rotas "extratos" independentes (pode remover se não quiser)
  resources :extratos

  # Health check route
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA routes
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "valor_contrato" => "painel_contratos#valor_contrato", as: :valor_contrato

  # root
  root "painel_contratos#index"

  # API
  namespace :api do
    namespace :v1 do
      resources :contratos, only: [ :index, :show ]
    end
  end
end
