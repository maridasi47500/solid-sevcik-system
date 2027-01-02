require "test_helper"

class CatalogControllerTest < ActionDispatch::IntegrationTest
  test "should get hello" do
    get catalog_hello_url
    assert_response :success
  end
end
