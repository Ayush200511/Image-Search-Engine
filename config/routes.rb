Rails.application.routes.draw do
  root "images#index"
  get "/images/:id", to: "images#show", as: "image"
end
