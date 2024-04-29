class MemberInvitation < ApplicationRecord
  def self.invite(session, params)
    response = fraday_api(session[:token]).post(Settings.api.member_invitation.invite) do |request|
      request.body = { email: params[:email], channelid: params[:channelid], workspace_id: params[:workspace_id] }.to_json
    end
    Rails.logger.info("MemberInvitation")
    Rails.logger.info(response.body)
    return JSON.parse(response.body) if response.status == 200
  end
end