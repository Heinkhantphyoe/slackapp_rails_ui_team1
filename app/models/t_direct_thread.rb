class TDirectThread < ApplicationRecord
  def self.send_direct_thread_msg(session)
    response = fraday_api(session[:token]).post("/directthreadmsg") do |request|
      request.headers['Content-Type'] = 'application/json'
      request.body = { 
        directthreadmsg: session[:message],
        t_direct_message_id: session[:t_direct_message_id],
        m_user_id: session[:user_id]
      }.to_json
    end
    return response
  end

  def self.get_direct_thread_msg(session)
    response = fraday_api(session[:token]).get("/directthreadmsg") do |request|
        request.body = {
          user_id: session[:user_id],
          s_user_id: session[:s_user_id],
          t_direct_message_id: session[:t_direct_message_id]
        }.to_json
    end  
    return JSON.parse(response.body)
  end

  def self.delete_direct_thread_messages(session, params)
    Rails.logger.info("params[:id]")
    Rails.logger.info(params[:id])
    response = fraday_api(session[:token]).delete("/directthreadmsg") do |request|
        request.headers['Content-Type'] = 'application/json'
        request.body = {
          directthreadid: params[:id]
        }.to_json
    end
    return response
  end


end
