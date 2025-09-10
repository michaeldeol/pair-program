class Cart
  attr_reader :items, :discounts

  def initialize
    @items = []
    @discounts = []
  end

  def add_item(item)
    @items << item
  end

  def remove_item(item)
    @items.delete(item)
  end

  def add_discount(discount)
    @discounts << discount
  end

  def total
    subtotal = @items.sum(&:price)
    @discounts.reduce(subtotal) { |total, discount| discount.apply(total, @items) }
  end
end
