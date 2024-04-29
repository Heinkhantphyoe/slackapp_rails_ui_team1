class ApplicationRecord
  # def self.fraday_api()
  #   Faraday.new(
  #     url: Settings.api_host,
  #     headers: {
  #       'Content-Type' => 'application/json',
  #     } 
  #   ) do |builder|
  #     builder.options[:timeout] = 3600
  #   end
  # end
  
  def self.fraday_api(token = nil)
    Faraday.new(
      url: Settings.api_host,
      headers: {
        'Content-Type' => 'application/json',
        'Authorization' => token ? "Bearer #{token}" : ""
      } 
    ) do |builder|
      builder.options[:timeout] = 3600
    end
  end

end
