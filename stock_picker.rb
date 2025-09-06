# Implement a method #stock_picker that takes in an array of stock prices, one for each hypothetical day. It should return a pair of days representing the best day to buy and the best day to sell. Days start at 0.

def stock_picker(prices)
  best_buy = prices[0]
  lowest_idx = 0
  profit = 0
  result = []

  prices.each_with_index do |price, idx|
    if price < best_buy
      best_buy = price
      lowest_idx = idx
    end

    if price - best_buy > profit
      profit = price - best_buy
      result = [lowest_idx, idx]
    end
  end
  result
end

prices = [17, 3, 6, 9, 15, 8, 6, 1, 10]

p stock_picker(prices)
