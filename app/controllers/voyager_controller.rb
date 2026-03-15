class VoyagerController < ApplicationController
  PLANETS = {
    "trappist" => {
      name: "TRAPPIST-1",
      description: "A red dwarf star located 40 light-years away. It hosts seven Earth-sized planets, three of which reside in the habitable zone.",
      stats: { gravity: "0.85g", distance: "39.6 ly", temperature: "-12°C" },
      color: "radial-gradient(circle at 30% 30%, #ff4d4d, #8b0000)"
    },
    "proxima" => {
      name: "Proxima Centauri",
      description: "The closest known star to the Sun. It hosts Proxima b, an Earth-mass planet that orbits in the star's habitable zone.",
      stats: { gravity: "1.1g", distance: "4.2 ly", temperature: "-39°C" },
      color: "radial-gradient(circle at 30% 30%, #ff944d, #b35900)"
    },
    "kepler" => {
      name: "Kepler-186f",
      description: "The first Earth-sized planet found in the habitable zone of another star. It orbits a red dwarf star about 500 light-years away.",
      stats: { gravity: "1.0g", distance: "492 ly", temperature: "-46°C" },
      color: "radial-gradient(circle at 30% 30%, #4da6ff, #004d99)"
    }
  }.freeze

  FEEDS = {
    "summary" => "Mission Voyager-1 is currently cruising at 17 km/s through interstellar space. All systems are nominal. Next signal transmission in 4 hours.",
    "technical" => "Sensors detected a slight increase in cosmic radiation. Gravity-shield stabilizers operating at 94% efficiency. Atmosphere scrubbers are within standard parameters.",
    "records" => "Stardate 2026.074: Observed a unique resonance pattern in the nearby nebula. Previous records suggest this is indicative of a pulsar remnant."
  }.freeze

  def index
    @planets = PLANETS
    @selected_planet = PLANETS["trappist"]
    @current_feed = FEEDS["summary"]
    
    # Lesson 4: Timeline Analysis (Simulating Cube/Fabric Data)
    @time_period = params[:time_period] || "2025"
    @sensor_readings = {
      "radiation" => rand(40..60),
      "velocity" => rand(15..20),
      "dark_matter" => rand(2..10),
      "anomaly_count" => rand(0..5)
    }
  end

  # For Stimulus update (dropdown)
  def planet
    @selected_planet = PLANETS[params[:id]] || PLANETS["trappist"]
    render partial: "planet_details", locals: { planet: @selected_planet }
  end

  # For Turbo Frame update (buttons)
  def feed
    @current_feed = FEEDS[params[:type]] || FEEDS["summary"]
    render partial: "mission_feed", locals: { feed: @current_feed }
  end

  # For ActionCable / Turbo Streams real-time broadcast
  def broadcast
    @message = "Incoming Signal: #{Time.now.strftime('%H:%M:%S')} - Deep space resonance detected."
    
    # This broadcasts to ALL connected clients!
    Turbo::StreamsChannel.broadcast_prepend_to(
      "voyager_signals",
      target: "broadcast-logs",
      partial: "voyager/broadcast_log",
      locals: { message: @message }
    )

    head :no_content # No response needed for the caller, as the broadcast handles the UI
  end

  # For synchronous Turbo Streams (Lesson 2 technique)
  def scan
    @timestamp = Time.now.strftime('%H:%M:%S')
    respond_to do |format|
      format.turbo_stream
    end
  end
end
