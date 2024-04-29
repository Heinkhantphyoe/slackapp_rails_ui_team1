class Home < ApplicationRecord
  
  def self.getHome(session)
    response = fraday_api(session[:token]).get(Settings.api.home.get) do |request|
      request.body = { workspace_id: session[:workspace_id], user_id: session[:user_id]}.to_json
    end
    
    return JSON.parse(response.body)
  end

end