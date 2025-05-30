require "test_helper"

class CapsulesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get capsules_index_url
    assert_response :success
  end

  test "should get new" do
    get capsules_new_url
    assert_response :success
  end

  test "should get create" do
    get capsules_create_url
    assert_response :success
  end
end
