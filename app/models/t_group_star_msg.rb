class TGroupStarMsg < ApplicationRecord
    private 
    def self.createTGroupStarMsg(session, params)
        response = fraday_api(session[:token]).post(Settings.api.t_group_star_message.create) do |req|
         req.body = {
          msgid: params[:id],
          user_id: params[:user_id]
        }.to_json
      end
    end

    private 
    def self.deleteTGroupStarMsg(session, params)
        response = fraday_api(session[:token]).post(Settings.api.t_group_star_message.unstar) do |req|
         req.body = {msgid: params[:id],
                    user_id: params[:user_id]}.to_json
      end
    end
end


