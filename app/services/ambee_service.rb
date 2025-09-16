class AmbeeService
    include HTTParty
    base_uri "https://api.ambeedata.com"
    def self.weather(lat,lon)
        get("/weather/latest/by-lat-lng", {
            query: {lat: lat.to_s, lng: lon.to_s},
            headers: {"x-api-key" => ENV["AMBEE_API_KEY"]}
        })
        end
    end