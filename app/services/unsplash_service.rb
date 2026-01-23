require "net/http"
require "json"

class UnsplashService
  BASE_URL = "https://api.unsplash.com/search/photos"

  def self.search(query)
    url = URI("#{BASE_URL}?query=#{query}&per_page=20")
    request = Net::HTTP::Get.new(url)
    request["Authorization"] = "Client-ID #{ENV['UNSPLASH_ACCESS_KEY']}"

    response = Net::HTTP.start(url.host, url.port, use_ssl: true) do |http|
      http.request(request)
    end

    JSON.parse(response.body)["results"]
  rescue
    []
  end
end
