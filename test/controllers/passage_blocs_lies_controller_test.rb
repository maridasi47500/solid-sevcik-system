require "test_helper"

class PassageBlocsLiesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @passage_bloc_lie = passage_blocs_lies(:one)
  end

  test "should get index" do
    get passage_blocs_lies_url
    assert_response :success
  end

  test "should get new" do
    get new_passage_bloc_lie_url
    assert_response :success
  end

  test "should create passage_bloc_lie" do
    assert_difference("PassageBlocLie.count") do
      post passage_blocs_lies_url, params: { passage_bloc_lie: { bloc_id: @passage_bloc_lie.bloc_id, note_adaptation: @passage_bloc_lie.note_adaptation, ordre: @passage_bloc_lie.ordre, passage_id: @passage_bloc_lie.passage_id } }
    end

    assert_redirected_to passage_bloc_lie_url(PassageBlocLie.last)
  end

  test "should show passage_bloc_lie" do
    get passage_bloc_lie_url(@passage_bloc_lie)
    assert_response :success
  end

  test "should get edit" do
    get edit_passage_bloc_lie_url(@passage_bloc_lie)
    assert_response :success
  end

  test "should update passage_bloc_lie" do
    patch passage_bloc_lie_url(@passage_bloc_lie), params: { passage_bloc_lie: { bloc_id: @passage_bloc_lie.bloc_id, note_adaptation: @passage_bloc_lie.note_adaptation, ordre: @passage_bloc_lie.ordre, passage_id: @passage_bloc_lie.passage_id } }
    assert_redirected_to passage_bloc_lie_url(@passage_bloc_lie)
  end

  test "should destroy passage_bloc_lie" do
    assert_difference("PassageBlocLie.count", -1) do
      delete passage_bloc_lie_url(@passage_bloc_lie)
    end

    assert_redirected_to passage_blocs_lies_url
  end
end
