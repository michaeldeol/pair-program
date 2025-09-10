class Buy2Get1Free < Discount
  def apply(total, items)
    items.sort_by(&:price).each_slice(3) do |group|
      total -= group.first.price if group.size == 3
    end
    total
  end
end