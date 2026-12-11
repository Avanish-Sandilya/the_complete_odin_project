def stock_picker (stocks)
  difference = 0
  sol_array = Array.new(2)
  stocks.each_with_index do |stock,index|
    stocks[(index+1)..].each_with_index do |inner_stock,inner_index|
      if inner_stock-stock>difference
        difference=inner_stock-stock
        sol_array[0]=index
        sol_array[1]=index+1+inner_index
      end
    end
  end
  sol_array
end

print stock_picker([17,3,6,9,15,8,6,1,10])
