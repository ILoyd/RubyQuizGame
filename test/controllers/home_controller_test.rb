require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "should get index and only display categories and difficulties with questions" do
    Category.create!(name: "Üres Kategória")
    Difficulty.create!(name: "Extrém")

    get root_path
    assert_response :success
    assert_select "h3", "Szabályok"
    assert_select "form[action=?]", create_score_path

    assert_select ".checkbox-group label", { text: /Film/, count: 1 }
    assert_select ".checkbox-group label", { text: /Történelem/, count: 1 }
    assert_select "select[name='score[difficulty_id]'] option", { text: "Könnyű", count: 1 }
    assert_select "select[name='score[difficulty_id]'] option", { text: "Közepes", count: 1 }
    assert_select "select[name='score[difficulty_id]'] option", { text: "Nehéz", count: 1 }

    assert_select ".checkbox-group label", { text: /Üres Kategória/, count: 0 }
    assert_select "select[name='score[difficulty_id]'] option", { text: "Extrém", count: 0 }
  end
end