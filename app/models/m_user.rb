class MUser < ApplicationRecord
  # extend ActiveModel::Naming
  # include ActiveModel::Conversion
  # def persisted?
  #     false
  # end

  def self.get_direct_messages(session)
      response = fraday_api(session[:token]).get("/m_users/#{session[:s_user_id]}") do |request|
          request.body = { 
            workspace_id: session[:workspace_id],
            user_id: session[:user_id],
            r_group_size: session[:r_group_size]
          }.to_json
      end  
      return JSON.parse(response.body)
  end

  def self.get_all_unread(session)
    # Rails.logger.info("GetAll Unread")
    # Rails.logger.info(session[:user_id])
    response = fraday_api(session[:token]).get("/allunread") do |request|
      request.body = {
        user_id: session[:user_id]
     }.to_json
    end
    Rails.logger.info("Unread]]]]]")
    Rails.logger.info(response)
    return JSON.parse(response.body)
  end

  def self.get_all_thread(session)
    response = fraday_api(session[:token]).get("/thread") do |request|
      request.body = {
        user_id: session[:user_id]
    }.to_json
    end
    return JSON.parse(response.body)
  end

  def self.get_all_stars(session)
    response = fraday_api(session[:token]).get("/starlists") do |request|
      request.body = {
        user_id: session[:user_id]
    }.to_json
    end
    return JSON.parse(response.body)
  end

  def self.get_all_mention(session)
    response = fraday_api(session[:token]).get("/mentionlists") do |request|
      request.body = {
        user_id: session[:user_id]
    }.to_json
    end
    return JSON.parse(response.body)
  end

  def self.get_all_manage(session)
    response = fraday_api(session[:token]).get("/usermanage") do |request|
      request.body = {
        workspace_id: session[:workspace_id]
    }.to_json
    end
    return JSON.parse(response.body)
  end

  def self.member_confirm(params)
    response = fraday_api().get(Settings.api.member_invitation.invitation_confirm) do |request|
      request.body = {channel_id: params[:channelid], workspace_id: params[:workspaceid], email: params[:email]}.to_json
    end
    return JSON.parse(response.body) if response.status == 200
  end 

  def self.refresh(session)
    response = fraday_api(session[:token]).get(Settings.api.refresh.create) do |request|
      request.body = {user_id: session[:user_id]}.to_json
    end
  end


end
