require "test_helper"

class OeuvrePassagesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @oeuvre_passage = oeuvres_passages(:one)
  end

  test "should get index" do
    get oeuvres_passages_url
    assert_response :success
  end

  test "should get new" do
    get new_oeuvre_passage_url
    assert_response :success
  end

  test "should create oeuvre_passage" do
    assert_difference("OeuvrePassage.count") do
      post oeuvres_passages_url, params: { oeuvre_passage: { categorie_technique: @oeuvre_passage.categorie_technique, lilypond_extrait: @oeuvre_passage.lilypond_extrait, notes_analyse: @oeuvre_passage.notes_analyse, oeuvre_titre: @oeuvre_passage.oeuvre_titre, opus_analyse: @oeuvre_passage.opus_analyse, passage_ref: @oeuvre_passage.passage_ref } }
    end

    assert_redirected_to oeuvre_passage_url(OeuvrePassage.last)
  end

  test "should show oeuvre_passage" do
    get oeuvre_passage_url(@oeuvre_passage)
    assert_response :success
  end

  test "should get edit" do
    get edit_oeuvre_passage_url(@oeuvre_passage)
    assert_response :success
  end

  test "should update oeuvre_passage" do
    patch oeuvre_passage_url(@oeuvre_passage), params: { oeuvre_passage: { categorie_technique: @oeuvre_passage.categorie_technique, lilypond_extrait: @oeuvre_passage.lilypond_extrait, notes_analyse: @oeuvre_passage.notes_analyse, oeuvre_titre: @oeuvre_passage.oeuvre_titre, opus_analyse: @oeuvre_passage.opus_analyse, passage_ref: @oeuvre_passage.passage_ref } }
    assert_redirected_to oeuvre_passage_url(@oeuvre_passage)
  end

  test "should destroy oeuvre_passage" do
    assert_difference("OeuvrePassage.count", -1) do
      delete oeuvre_passage_url(@oeuvre_passage)
    end

    assert_redirected_to oeuvres_passages_url
  end
end
