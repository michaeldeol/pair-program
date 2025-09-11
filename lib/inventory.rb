class Inventory
	def initialize
		@stock = Hash.new
	end

	def set_stock(sku, amount)
		@stock[sku] = amount
	end

	def add_stock(sku, amount)
		@stock[sku] += amount
	end

	def remove_stock(sku, amount)
		@stock[sku] -= amount if @stock[sku] >= amount
	end

	def stock_level(sku)
		@stock[sku]
	end

	def delete_stock(sku)
		@stock.delete(sku)
	end

	def low_stock(threshold = 5)
		@stock.select { |_, v| v <= threshold }
	end

	def out_of_stock
		@stock.select { |_, v| v == 0 }
	end

	def restocked(previous_stock)
		@stock.select { |sku, v| previous_stock[sku] == 0 && v > 0 }
	end
end