class TDirectMessage < ApplicationRecord
  def self.send_direct_messages(params, session)
    response = fraday_api(session[:token]).post("/directmsg") do |request|
      request.headers['Content-Type'] = 'application/json'
      request.body = { 
        message: params[:message], 
        send_user_id: session[:user_id],
        receive_user_id: session[:s_user_id]
      }.to_json
    end
    return response
  end

  def self.delete_direct_messages(session, params)
    response = fraday_api(session[:token]).delete("/directmsg/#{params[:id]}") do |request|
        request.headers['Content-Type'] = 'application/json'
        request.body = {
          id: params[:id]
        }.to_json
    end
    Rails.logger.info("DELETE msg")
    Rails.logger.info(response)
    return response
  end

end
