class TGroupStarThread < ApplicationRecord
  private 
  def self.createThreadStar(session, params)
      response = fraday_api(session[:token]).post(Settings.api.t_group_thread_star_message.create) do |req|
       req.body = {threadmsgid: params[:id], user_id: params[:user_id]}.to_json
    end
  end

  private 
  def self.destroyThreadStar(session, params)
      response = fraday_api(session[:token]).post(Settings.api.t_group_thread_star_message.unstar) do |req|
       req.body = {threadmsgid: params[:id], user_id: params[:user_id]}.to_json
    end
  end
  
end
