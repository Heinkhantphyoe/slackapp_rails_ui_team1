class MChannel < ApplicationRecord

  require  'faraday'

  private 
  def self.createChannel(params, session)
    response = fraday_api(session[:token]).post(Settings.api.m_channel.create) do |request|
      request.body = { m_channel: { channel_name: params[:channel_name], channel_status: params[:channel_status],
                       workspace_id: session[:workspace_id], user_id: session[:user_id]}}.to_json
    end
    Rails.logger.info("Channellllll")
    Rails.logger.info(response)
    return JSON.parse(response.body)
  end

  private 
  def self.showChannel(session)
    response = fraday_api(session[:token]).get("#{Settings.api.m_channel.show}") do |request|
      request.body = {id: session[:s_channel_id], workspace_id: session[:workspace_id], user_id: session[:user_id]}.to_json
    end

    # response = fraday_api.get("#{Settings.api.m_channel.create}/channelshow/#{id}");
    JSON.parse(response.body)
  end

  private 
  
  private
  def self.editChannel(session,id)
    response = fraday_api(session[:token]).get("#{Settings.api.m_channel.edit}/#{id}");
    json_show = JSON.parse(response.body)
    channel = OpenStruct.new(json_show)
    channel
  end

  private
  def self.updateChannel(params, session)
    id = params[:id]
    response = fraday_api(session[:token]).put("#{Settings.api.m_channel.update}/#{id}") do |request|
      request.body = { m_channel: { channel_name: params[:channel_name], channel_status: params[:channel_status]},
      workspace_id: session[:workspace_id], user_id: session[:user_id]}.to_json
   end
    return JSON.parse(response.body)
  end

  private 
  def self.deleteChannel(params)
    response = fraday_api(session[:token]).post(Settings.api.m_channel.destroy) do |request|
      request.body = { s_channel_id: params[:id]}.to_json
    end
  end
  
  private
  def self.joinChannel(session,params)
    response = fraday_api(session[:token]).post(Settings.api.m_channel.join) do |request|
      request.body = { s_channel_id: session[:s_channel_id],userid: params[:userid]}.to_json
    end
    return JSON.parse(response.body)
  end
  
end
