def stock_picker(prices)
  return nil if prices.empty? || prices.length < 2

  max_profit = 0
  best_days = [0, 1]
  min_price_day = 0

  prices.each_with_index do |price, sell_day|
    next if sell_day == 0

    buy_day = min_price_day
    profit = price - prices[buy_day]

    if profit > max_profit
      max_profit = profit
      best_days = [buy_day, sell_day]
    end

    # Update the day with minimum price if current price is lower
    min_price_day = sell_day if price < prices[min_price_day]
  end

  best_days
end

# Test with the example from The Odin Project
puts "Testing stock_picker([17,3,6,9,15,8,6,1,10]):"
result = stock_picker([17,3,6,9,15,8,6,1,10])
puts "Result: #{result.inspect}"
puts "Buy on day #{result[0]} at $#{[17,3,6,9,15,8,6,1,10][result[0]]}"
puts "Sell on day #{result[1]} at $#{[17,3,6,9,15,8,6,1,10][result[1]]}"
puts "Profit: $#{[17,3,6,9,15,8,6,1,10][result[1]] - [17,3,6,9,15,8,6,1,10][result[0]]}"
puts

# Additional test cases
puts "Additional tests:"
puts "stock_picker([7,1,5,3,6,4]): #{stock_picker([7,1,5,3,6,4]).inspect} # Expected: [1,4] for $5 profit"
puts "stock_picker([7,6,4,3,1]): #{stock_picker([7,6,4,3,1]).inspect} # Expected: [3,4] or similar, no profit possible"
puts "stock_picker([1,2,3,4,5]): #{stock_picker([1,2,3,4,5]).inspect} # Expected: [0,4] for $4 profit"
