class TDirectStarMsg < ApplicationRecord
  def self.create_direct_star_msg(session, params)
    response = fraday_api(session[:token]).post("/star") do |request|
      request.headers['Content-Type'] = 'application/json'
      request.body = { 
        user_id: session[:user_id], 
        directmsgid: params[:id]
      }.to_json
    end
    return response
  end

  def self.delete_direct_star_msg(session, params)
    response = fraday_api(session[:token]).delete("/unstar") do |request|
        request.headers['Content-Type'] = 'application/json'
        request.body = {
          directmsgid: params[:id]
        }.to_json
    end
    return response
  end
end
