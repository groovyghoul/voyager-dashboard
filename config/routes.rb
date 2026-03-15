Rails.application.routes.draw do
  root "voyager#index"
  get "voyager/planet/:id", to: "voyager#planet", as: :voyager_planet
  get "voyager/feed/:type", to: "voyager#feed", as: :voyager_feed
  post "voyager/broadcast", to: "voyager#broadcast", as: :voyager_broadcast
  post "voyager/scan", to: "voyager#scan", as: :voyager_scan
end
