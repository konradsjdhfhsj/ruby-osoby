require "application_system_test_case"

class LudziesTest < ApplicationSystemTestCase
  setup do
    @ludzy = ludzies(:one)
  end

  test "visiting the index" do
    visit ludzies_url
    assert_selector "h1", text: "Ludzies"
  end

  test "should create ludzie" do
    visit ludzies_url
    click_on "New ludzie"

    fill_in "Imie", with: @ludzy.imie
    fill_in "Nazwisko", with: @ludzy.nazwisko
    fill_in "Opis", with: @ludzy.opis
    fill_in "Wiek", with: @ludzy.wiek
    click_on "Create Ludzie"

    assert_text "Ludzie was successfully created"
    click_on "Back"
  end

  test "should update Ludzie" do
    visit ludzy_url(@ludzy)
    click_on "Edit this ludzie", match: :first

    fill_in "Imie", with: @ludzy.imie
    fill_in "Nazwisko", with: @ludzy.nazwisko
    fill_in "Opis", with: @ludzy.opis
    fill_in "Wiek", with: @ludzy.wiek
    click_on "Update Ludzie"

    assert_text "Ludzie was successfully updated"
    click_on "Back"
  end

  test "should destroy Ludzie" do
    visit ludzy_url(@ludzy)
    click_on "Destroy this ludzie", match: :first

    assert_text "Ludzie was successfully destroyed"
  end
end
