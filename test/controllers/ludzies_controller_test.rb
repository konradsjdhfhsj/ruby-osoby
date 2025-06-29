require "test_helper"

class LudziesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @ludzy = ludzies(:one)
  end

  test "should get index" do
    get ludzies_url
    assert_response :success
  end

  test "should get new" do
    get new_ludzy_url
    assert_response :success
  end

  test "should create ludzy" do
    assert_difference("Ludzie.count") do
      post ludzies_url, params: { ludzy: { imie: @ludzy.imie, nazwisko: @ludzy.nazwisko, opis: @ludzy.opis, wiek: @ludzy.wiek } }
    end

    assert_redirected_to ludzy_url(Ludzie.last)
  end

  test "should show ludzy" do
    get ludzy_url(@ludzy)
    assert_response :success
  end

  test "should get edit" do
    get edit_ludzy_url(@ludzy)
    assert_response :success
  end

  test "should update ludzy" do
    patch ludzy_url(@ludzy), params: { ludzy: { imie: @ludzy.imie, nazwisko: @ludzy.nazwisko, opis: @ludzy.opis, wiek: @ludzy.wiek } }
    assert_redirected_to ludzy_url(@ludzy)
  end

  test "should destroy ludzy" do
    assert_difference("Ludzie.count", -1) do
      delete ludzy_url(@ludzy)
    end

    assert_redirected_to ludzies_url
  end
end
