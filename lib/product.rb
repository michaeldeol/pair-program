class Product
	attr_reader :name, :sku

	def initialize(name, sku)
		@name = name
		@sku = sku
	end
end
