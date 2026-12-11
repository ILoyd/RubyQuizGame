require "test_helper"

class ScoreTest < ActiveSupport::TestCase
  test "cannot save score without name" do
    score = Score.new(difficulty: difficulties(:easy), categories: "Film")
    assert_not score.save, "Név nélkül is elmentette a pontszámot"
  end

  test "cannot save score without categories" do
    score = Score.new(name: "Teszt Elek", difficulty: difficulties(:easy))
    assert_not score.save, "Kategória nélkül is elmentette a pontszámot"
  end

  test "cannot save score without difficulty" do
    score = Score.new(name: "Teszt Elek", categories: "Film")
    assert_not score.save, "Nehézség nélkül is elmentette a pontszámot"
  end

  test "sets starting tokens based on difficulty" do
    easy_score = Score.create!(name: "Teszt 1", difficulty: difficulties(:easy), categories: "Film")
    medium_score = Score.create!(name: "Teszt 2", difficulty: difficulties(:medium), categories: "Film")
    hard_score = Score.create!(name: "Teszt 3", difficulty: difficulties(:hard), categories: "Film")

    assert_equal 500, easy_score.remaining_tokens
    assert_equal 750, medium_score.remaining_tokens
    assert_equal 1000, hard_score.remaining_tokens
  end
end