require "test_helper"

class CatalogueBlocsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @catalogue_bloc = catalogue_blocs(:one)
  end

  test "should get index" do
    get catalogue_blocs_url
    assert_response :success
  end

  test "should get new" do
    get new_catalogue_bloc_url
    assert_response :success
  end

  test "should create catalogue_bloc" do
    assert_difference("CatalogueBloc.count") do
      post catalogue_blocs_url, params: { catalogue_bloc: { bloc_no: @catalogue_bloc.bloc_no, book: @catalogue_bloc.book, categorie_technique: @catalogue_bloc.categorie_technique, lilypond_code: @catalogue_bloc.lilypond_code, nom_titre: @catalogue_bloc.nom_titre, notes_pedagogiques: @catalogue_bloc.notes_pedagogiques, opus: @catalogue_bloc.opus, part: @catalogue_bloc.part, texte_no: @catalogue_bloc.texte_no } }
    end

    assert_redirected_to catalogue_bloc_url(CatalogueBloc.last)
  end

  test "should show catalogue_bloc" do
    get catalogue_bloc_url(@catalogue_bloc)
    assert_response :success
  end

  test "should get edit" do
    get edit_catalogue_bloc_url(@catalogue_bloc)
    assert_response :success
  end

  test "should update catalogue_bloc" do
    patch catalogue_bloc_url(@catalogue_bloc), params: { catalogue_bloc: { bloc_no: @catalogue_bloc.bloc_no, book: @catalogue_bloc.book, categorie_technique: @catalogue_bloc.categorie_technique, lilypond_code: @catalogue_bloc.lilypond_code, nom_titre: @catalogue_bloc.nom_titre, notes_pedagogiques: @catalogue_bloc.notes_pedagogiques, opus: @catalogue_bloc.opus, part: @catalogue_bloc.part, texte_no: @catalogue_bloc.texte_no } }
    assert_redirected_to catalogue_bloc_url(@catalogue_bloc)
  end

  test "should destroy catalogue_bloc" do
    assert_difference("CatalogueBloc.count", -1) do
      delete catalogue_bloc_url(@catalogue_bloc)
    end

    assert_redirected_to catalogue_blocs_url
  end
end
