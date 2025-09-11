require 'minitest/autorun'
require_relative '../lib/product'
require_relative '../lib/inventory'
require_relative '../lib/inventory_manager'

class TestProduct < Minitest::Test
  def test_initialization
    product = Product.new('Widget', 'SKU123')
    assert_equal 'Widget', product.name
    assert_equal 'SKU123', product.sku
  end
end

class TestInventory < Minitest::Test
  def setup
    @inventory = Inventory.new
  end

  def test_set_and_get_stock
    @inventory.set_stock('SKU123', 10)
    assert_equal 10, @inventory.stock_level('SKU123')
  end

  def test_add_and_remove_stock
    @inventory.set_stock('SKU123', 10)
    @inventory.add_stock('SKU123', 5)
    assert_equal 15, @inventory.stock_level('SKU123')
    @inventory.remove_stock('SKU123', 5)
    assert_equal 10, @inventory.stock_level('SKU123')
  end

  def test_delete_stock
    @inventory.set_stock('SKU123', 10)
    @inventory.delete_stock('SKU123')
    assert_nil @inventory.stock_level('SKU123')
  end

  def test_low_stock
    @inventory.set_stock('SKU123', 3)
    low = @inventory.low_stock(5)
    assert_includes low.keys, 'SKU123'
  end

  def test_out_of_stock
    @inventory.set_stock('SKU123', 0)
    out = @inventory.out_of_stock
    assert_includes out.keys, 'SKU123'
  end

  def test_restocked
    previous_stock = { 'SKU123' => 0 }
    @inventory.set_stock('SKU123', 5)
    restocked = @inventory.restocked(previous_stock)
    assert_includes restocked.keys, 'SKU123'
  end
end

class TestInventoryManager < Minitest::Test
  def setup
    @manager = InventoryManager.new
    @product = Product.new('Widget', 'SKU123')
    @manager.add_product(@product, 10)
  end

  def test_add_and_remove_product
    assert @manager.products.key?('SKU123')
    @manager.remove_product('SKU123')
    refute @manager.products.key?('SKU123')
    assert_nil @manager.stock_level('SKU123')
  end

  def test_add_and_remove_stock
    @manager.add_stock('SKU123', 5)
    assert_equal 15, @manager.stock_level('SKU123')
    @manager.remove_stock('SKU123', 5)
    assert_equal 10, @manager.stock_level('SKU123')
  end

  def test_stock_available
    assert @manager.stock_available?('SKU123')
    @manager.remove_stock('SKU123', 10)
    refute @manager.stock_available?('SKU123')
  end

  def test_low_stock_alerts
    @manager.inventory.set_stock('SKU123', 3)
    assert_includes @manager.low_stock_alerts, @product
  end

  def test_out_of_stock_alerts
    @manager.inventory.set_stock('SKU123', 0)
    assert_includes @manager.out_of_stock_alerts, @product
  end

  def test_restocked_alerts
    previous_stock = { 'SKU123' => 0 }
    @manager.inventory.set_stock('SKU123', 5)
    assert_includes @manager.restocked_alerts(previous_stock), @product
  end
end
