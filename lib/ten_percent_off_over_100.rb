class TenPercentOffOver100 < Discount
  def apply(total, items)
    total > 100 ? total * 0.9 : total
  end
end