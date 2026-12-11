require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  test "cannot save category without name" do
    category = Category.new
    assert_not category.save, "Név nélkül is elmentette a kategóriát"
  end

  test "cannot save category with existing name" do
    existing = categories(:film)
    duplicate = Category.new(name: existing.name)
    assert_not duplicate.save, "Duplikált névvel is elmentette a kategóriát"
  end

  test "cannot save category with existing name regardless of case" do
    existing = categories(:film)
    duplicate = Category.new(name: existing.name.upcase)
    assert_not duplicate.save, "Eltérő kis-/nagybetűs duplikátumot is elmentett"
  end

  test "can save valid unique category" do
    category = Category.new(name: "Zene")
    assert category.save, "Érvényes, egyedi kategória mentése sikertelen"
  end
end