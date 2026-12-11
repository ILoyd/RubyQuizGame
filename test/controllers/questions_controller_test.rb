require "test_helper"

class QuestionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @question = questions(:film_1)
  end

  test "should create question" do
    assert_difference("Question.count", 1) do
      post questions_path, params: {
        question: {
          text: "Új teszt kérdés?",
          answer1: "A",
          answer2: "B",
          answer3: "C",
          answer4: "D",
          correct_answer: 1,
          category_id: categories(:film).id,
          difficulty_id: difficulties(:easy).id
        }
      }
    end

    assert_redirected_to questions_path
  end

  test "should not create invalid question" do
    assert_no_difference("Question.count") do
      post questions_path, params: {
        question: { text: "" }
      }
    end

    assert_response :success
  end

  test "should get edit" do
    get edit_question_path(@question)
    assert_response :success
  end

  test "should update question" do
    patch question_path(@question), params: {
      question: { text: "Módosított kérdés?" }
    }

    assert_redirected_to questions_path
    @question.reload
    assert_equal "Módosított kérdés?", @question.text
  end

  test "should not update invalid question" do
    patch question_path(@question), params: {
      question: { text: "" }
    }

    assert_response :success
    @question.reload
    assert_not_equal "", @question.text
  end

  test "should destroy question" do
    assert_difference("Question.count", -1) do
      delete question_path(@question)
    end

    assert_redirected_to questions_path
  end
end