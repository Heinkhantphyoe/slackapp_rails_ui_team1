require "test_helper"

class MWorkspacesControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get m_workspaces_new_url
    assert_response :success
  end
end
