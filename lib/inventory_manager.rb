
class InventoryManager
	attr_reader :products, :inventory

	def initialize
		@products = {}
		@inventory = Inventory.new
	end

	def add_product(product, initial_stock = 0)
		@products[product.sku] = product
		@inventory.set_stock(product.sku, initial_stock)
	end

	def remove_product(sku)
		@products.delete(sku)
		@inventory.delete_stock(sku)
	end

	def add_stock(sku, amount)
		@inventory.add_stock(sku, amount) if @products.key?(sku)
	end

	def remove_stock(sku, amount)
		@inventory.remove_stock(sku, amount) if @products.key?(sku)
	end

	def stock_available?(sku)
		@products.key?(sku) && @inventory.stock_level(sku) > 0
	end

	def stock_level(sku)
		@inventory.stock_level(sku)
	end

	def low_stock_alerts(threshold = 5)
		low = @inventory.low_stock(threshold)
		@products.values.select { |p| low.key?(p.sku) }
	end

	def out_of_stock_alerts
		out = @inventory.out_of_stock
		@products.values.select { |p| out.key?(p.sku) }
	end

	def restocked_alerts(previous_stock)
		restocked = @inventory.restocked(previous_stock)
		@products.values.select { |p| restocked.key?(p.sku) }
	end
end
