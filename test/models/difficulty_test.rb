require "test_helper"

class DifficultyTest < ActiveSupport::TestCase
  test "cannot save difficulty without name" do
    difficulty = Difficulty.new
    assert_not difficulty.save, "Név nélkül is elmentette a nehézséget"
  end

  test "cannot save difficulty with existing name" do
    existing = difficulties(:easy)
    duplicate = Difficulty.new(name: existing.name)
    assert_not duplicate.save, "Duplikált névvel is elmentette a nehézséget"
  end

  test "cannot save difficulty with existing name regardless of case" do
    existing = difficulties(:easy)
    duplicate = Difficulty.new(name: existing.name.downcase)
    assert_not duplicate.save, "Eltérő kis-/nagybetűs duplikátumot is elmentett"
  end

  test "can save valid unique difficulty" do
    difficulty = Difficulty.new(name: "Extrém")
    assert difficulty.save, "Érvényes, egyedi nehézség mentése sikertelen"
  end
end