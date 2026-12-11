require "application_system_test_case"

class CreateQuestionsTest < ApplicationSystemTestCase
  test "creating a new question and finding it in the list" do
    visit questions_path
    click_on "Új kérdés"

    assert_selector "h2", text: "Új kérdés"

    fill_in "Kérdés", with: "Melyik évben jelent meg az első Star Wars film?"
    fill_in "Válasz1", with: "1975"
    fill_in "Válasz2", with: "1977"
    fill_in "Válasz3", with: "1980"
    fill_in "Válasz4", with: "1983"
    select "2", from: "Helyes válasz sorszáma (1-4)"
    select "Közepes", from: "Nehézség"
    select "Film", from: "Kategória"

    click_on "Mentés"

    assert_selector "table.data-table"
    fill_in "search", with: "Star Wars"
    click_on "Keresés"

    assert_selector "tbody td", text: "Melyik évben jelent meg az első Star Wars film?"
    assert_selector "tbody td", text: "1977"
    assert_selector "tbody td", text: "Film"
    assert_selector "tbody td", text: "Közepes"
  end
end
