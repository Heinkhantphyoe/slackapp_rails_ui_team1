class TDirectStarThread < ApplicationRecord

  def self.direct_star_thread_messages(session,params)
      response = fraday_api(session[:token]).post("/starthread") do |request|
        request.headers['Content-Type'] = 'application/json'
        request.body = {
            user_id: session[:user_id],
            directthreadid: params[:id],
        }.to_json
      end
      return response
  end

  def self.direct_unstar_thread_messages(session,params)
    response = fraday_api(session[:token]).delete("/unstarthread") do |request|
        request.headers['Content-Type'] = 'application/json'
        request.body = {
          user_id: session[:user_id],
          directthreadid: params[:id],
        }.to_json
    end
    return response
  end
  
end