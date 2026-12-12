require "test_helper"

class CsrfProtectionTest < ActionDispatch::IntegrationTest
  setup do
    @original = ActionController::Base.allow_forgery_protection
    ActionController::Base.allow_forgery_protection = true
  end

  teardown do
    ActionController::Base.allow_forgery_protection = @original
  end

  test "a missing token is reported with a code the client can act on" do
    post meal_plans_url(format: :json), params: {}, as: :json

    assert_response :unprocessable_entity
    assert_equal "invalid_csrf_token", response.parsed_body["code"]
  end
end
