require "test_helper"

class GameFlowTest < ActionDispatch::IntegrationTest
  test "start game, bet all tokens on wrong answer, and see score first on leaderboard" do
    get root_path
    assert_response :success

    assert_difference("Score.count", 1) do
      post create_score_path, params: {
        score: {
          name: "Teszt Elek",
          difficulty_id: difficulties(:hard).id,
          categories: ["Biológia"]
        }
      }
    end

    score = Score.last
    assert_redirected_to game_path(score_id: score.id)
    follow_redirect!
    assert_response :success

    question = questions(:biology_5)
    assert_includes response.body, question.text

    wrong_index = (question.correct_answer % 4).to_s
    bets = { "0" => "0", "1" => "0", "2" => "0", "3" => "0" }
    bets[wrong_index] = score.remaining_tokens.to_s

    post process_answer_path, params: {
      score_id: score.id,
      question_id: question.id,
      bets: bets
    }

    assert_redirected_to scores_path
    follow_redirect!
    assert_response :success

    assert_select "tbody tr:first-child" do
      assert_select "td", "Teszt Elek"
      assert_select "td", "Nehéz"
      assert_select "td", "Biológia"
    end
  end
end