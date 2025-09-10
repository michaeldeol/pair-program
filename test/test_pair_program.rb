require 'minitest/autorun'
require_relative '../lib/cart'
require_relative '../lib/item'
require_relative '../lib/discount'
require_relative '../lib/buy_2_get_1_free'
require_relative '../lib/ten_percent_off_over_100'

class TestCart < Minitest::Test
  def setup
    @cart = Cart.new
    @item1 = Item.new('Apple', 50)
    @item2 = Item.new('Banana', 60)
  end

  def test_add_and_remove_item
    @cart.add_item(@item1)
    assert_includes @cart.items, @item1
    @cart.remove_item(@item1)
    refute_includes @cart.items, @item1
  end

  def test_total_without_discounts
    @cart.add_item(@item1)
    @cart.add_item(@item2)
    assert_equal 110, @cart.total
  end

  def test_ten_percent_off_over_100
    @cart.add_item(@item1)
    @cart.add_item(@item2)
    @cart.add_discount(TenPercentOffOver100.new)
    assert_equal 99, @cart.total
  end

  def test_buy_2_get_1_free
    item3 = Item.new('Orange', 40)
    @cart.add_item(@item1)
    @cart.add_item(@item2)
    @cart.add_item(item3)
    @cart.add_discount(Buy2Get1Free.new)
    # Assuming the cheapest item is free
    assert_equal 110, @cart.total
  end
end