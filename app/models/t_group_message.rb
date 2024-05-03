class TGroupMessage < ApplicationRecord

  private 
  def self.showGroupMessage(params, session)   
    fraday_api(session[:token]).post(Settings.api.t_group_message.create) do |req|
       req.body = {message: params[:t_group_message][:message],
      mention_name: params[:memtion_name],
      workspace_id: session[:workspace_id],
      user_id: session[:user_id],
      s_channel_id: session[:s_channel_id]}.to_json
    end
  end

  private 
  def self.deleteGroupMessage(session, params)   
    fraday_api(session[:token]).post(Settings.api.t_group_message.destroy) do |req|
       req.body = {id: params[:id],
                  s_channel_id: params[:s_channel_id]}.to_json
    end
  end


  private 
  def self.showGroupThreadMessage(session)   
    response = fraday_api(session[:token]).post(Settings.api.t_group_thread_message.show) do |req|
       req.body = {msgid: session[:s_group_message_id], s_channel_id: session[:s_channel_id], user_id: session[:user_id], s_group_message_id: session[:s_group_message_id],
      workspace_id: session[:workspace_id]}.to_json
    end
    JSON.parse(response.body)
  end

  private 
  def self.showThread(params, session)   
    response = fraday_api(session[:token]).post(Settings.api.t_group_thread_message.send) do |req|
       req.body = {
        threadmsg: params[:t_thread_message][:message],
        mention_name: params[:memtion_name],
        s_channel_id: session[:s_channel_id],
        user_id: session[:user_id],
        workspace_id: session[:workspace_id],
        s_group_message_id: session[:s_group_message_id]
      }.to_json
    end
    # return JSON.parse(response.body)
  end

  private
  def self.deleteThread(params, session)
    fraday_api(session[:token]).post(Settings.api.t_group_thread_delete.destroy) do |req|
      req.body = {threadmsgid: params[:id],
                  s_channel_id: session[:s_channel_id],
                  user_id: session[:user_id] }.to_json 
    end
  end
end


