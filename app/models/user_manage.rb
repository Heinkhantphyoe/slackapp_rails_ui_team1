class UserManage < ApplicationRecord
  def self.get_usermanage(session)
    response = fraday_api(session[:token]).get(Settings.api.user_manage.usermanage) do |request|
      request.body = { workspace_id: session[:workspace_id]}.to_json
    end
    return JSON.parse(response.body) if response.status == 200
  end

  def self.edit_usermanage(session, params)
    response = fraday_api(session[:token]).post("#{Settings.api.user_manage.edit}/#{params[:id]}") do |request|
      request.body = {}.to_json
    end
    return JSON.parse(response.body) if response.status == 200
  end

  def self.update_usermanage(session, params)
    response = fraday_api(session[:token]).post("#{Settings.api.user_manage.update}/#{params[:id]}") do |request|
      request.body = {}.to_json
    end
    return JSON.parse(response.body) if response.status == 200
  end

end