class TUserChannel < ApplicationRecord
    def self.showAllChannelUser(session)
      response = fraday_api(session[:token]).get(Settings.api.channel_user.create) do |req|
      req.body = {workspace_id: session[:workspace_id],s_channel_id: session[:s_channel_id]}.to_json
     end
      JSON.parse(response.body)
    end

    def self.removeChannelUser(session, params)
        fraday_api(session[:token]).delete(Settings.api.channel_user.destroy) do |req|
          req.body = {user_id: params[:user_id],s_channel_id: session[:s_channel_id]}.to_json
         end
    end

    def self.addChannelUser(session, params)
        status = fraday_api(session[:token]).post(Settings.api.t_user_channel.create) do |req|
          req.body = {user_id: params[:user_id],s_channel_id: session[:s_channel_id]}.to_json
        end
    end
end
