require "test_helper"

class QuestionTest < ActiveSupport::TestCase
  def setup
    @valid_params = {
      text: "Melyik évben jelent meg a Ruby?",
      answer1: "1991",
      answer2: "1995",
      answer3: "2000",
      answer4: "2004",
      correct_answer: 2,
      category: categories(:science),
      difficulty: difficulties(:medium)
    }
  end

  test "can save valid question" do
    question = Question.new(@valid_params)
    assert question.save, "Érvényes kérdés mentése sikertelen"
  end

  test "cannot save question without text" do
    question = Question.new(@valid_params.merge(text: nil))
    assert_not question.save, "Kérdésszöveg nélkül is elmentette a kérdést"
  end

  test "cannot save question without all four answers" do
    %i[answer1 answer2 answer3 answer4].each do |field|
      question = Question.new(@valid_params.merge(field => nil))
      assert_not question.save, "#{field} nélkül is elmentette a kérdést"
    end
  end

  test "cannot save question without correct_answer" do
    question = Question.new(@valid_params.merge(correct_answer: nil))
    assert_not question.save, "Helyes válasz nélkül is elmentette a kérdést"
  end

  test "cannot save question with out of range correct_answer" do
    [0, 5, -1].each do |invalid_value|
      question = Question.new(@valid_params.merge(correct_answer: invalid_value))
      assert_not question.save, "Érvénytelen correct_answer (#{invalid_value}) értékkel is elmentette"
    end
  end

  test "cannot save question without category" do
    question = Question.new(@valid_params.merge(category: nil))
    assert_not question.save, "Kategória nélkül is elmentette a kérdést"
  end

  test "cannot save question without difficulty" do
    question = Question.new(@valid_params.merge(difficulty: nil))
    assert_not question.save, "Nehézség nélkül is elmentette a kérdést"
  end
end