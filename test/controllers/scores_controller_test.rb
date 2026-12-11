require "test_helper"

class ScoresControllerTest < ActionDispatch::IntegrationTest
  test "should create score and redirect to game" do
    assert_difference("Score.count", 1) do
      post create_score_path, params: {
        score: {
          name: "Új Bajnok",
          difficulty_id: difficulties(:medium).id,
          categories: ["", "Film", "Sport"]
        }
      }
    end

    created_score = Score.last
    assert_equal "Film, Sport", created_score.categories
    assert_redirected_to game_path(score_id: created_score.id)
  end

  test "should not create invalid score" do
    assert_no_difference("Score.count") do
      post create_score_path, params: {
        score: {
          name: "",
          difficulty_id: difficulties(:easy).id,
          categories: [""]
        }
      }
    end

    assert_response :unprocessable_entity
  end
end