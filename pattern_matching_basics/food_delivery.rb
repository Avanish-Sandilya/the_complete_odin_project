def status(order)
  case order
  in { status: 'cancelled' }
    'Order cancelled'
  in { status: 'delivered', rating: Integer => n } if [4, 5].include?(n)
    'Thanks for the great rating'
  in { status: 'delivered' }
    'Delivered'
  in { status: 'on_the_way', rider: { name: String => name } }
    "#{name} is on the way"
  in { items: [] }
    'Cart is empty'
  else
    'Processing'
  end
end

puts status({ status: 'cancelled' })                  # Order cancelled
puts status({ status: 'delivered', rating: 5 })       # Thanks for the great rating!
puts status({ status: 'delivered', rating: 2 })       # Delivered
puts status({ status: 'on_the_way', rider: { name: 'Ravi' } }) # Ravi is on the way
puts status({ items: [] })                            # Cart is empty
puts status({ items: ['dosa'] })                      # Processing
