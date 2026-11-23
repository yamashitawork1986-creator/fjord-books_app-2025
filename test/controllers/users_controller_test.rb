# frozen_string_literal: true

require 'test_helper'

class UsersControllerTest < ActionDispatch::IntegrationTest
  test 'should redirect to login when not authenticated' do
    get users_url
    assert_redirected_to new_user_session_path
  end
end
