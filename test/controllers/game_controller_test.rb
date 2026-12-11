require "test_helper"

class GameControllerTest < ActionDispatch::IntegrationTest
  setup do
    @score = scores(:player_one)
    @question = questions(:film_1)
  end

  test "should get show when questions are available" do
    get game_path(score_id: @score.id)
    assert_response :success
  end

  test "should redirect to scores when no questions remain" do
    all_asked_ids = [
      questions(:film_1),
      questions(:film_2),
      questions(:sport_1),
      questions(:sport_2)
    ].map(&:id).join(",")

    get game_path(score_id: @score.id, asked_ids: all_asked_ids)
    assert_redirected_to scores_path
  end

  test "should update score and continue game when tokens are saved" do
    post process_answer_path, params: {
      score_id: @score.id,
      question_id: @question.id,
      bets: { "0" => "0", "1" => "0", "2" => "300", "3" => "200" }
    }

    assert_redirected_to game_path(score_id: @score.id, asked_ids: @question.id.to_s)
    @score.reload
    assert_equal 300, @score.remaining_tokens
    assert_equal 6, @score.correct_answers_count
  end

  test "should redirect to scores when zero tokens are saved" do
    post process_answer_path, params: {
      score_id: @score.id,
      question_id: @question.id,
      bets: { "0" => "500", "1" => "0", "2" => "0", "3" => "0" }
    }

    assert_redirected_to scores_path
    @score.reload
    assert_equal 5, @score.correct_answers_count
  end
end