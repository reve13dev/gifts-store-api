class CheckoutService
  def self.place!(user)
    carts = Cart.includes(:product).where(user_id: user.id).to_a
    return [false, "Cart is empty."] if carts.empty?

    carts.each do |c|
      if c.quantity > c.product.quantity
        return [false, "Quantity of #{c.product.name} should be less than or equal to #{c.product.quantity}"]
      end
    end

    total = carts.sum { |c| c.product.price * c.quantity }

    ActiveRecord::Base.transaction do
      payment = Payment.create!(user: user, amount: total, payment_date_time: Time.current)
      stamp = Time.current.strftime("%Y_%m_%d_%H_%M_%S")
      carts.each do |c|
        c.product.update!(quantity: c.product.quantity - c.quantity)
        Order.create!(
          user: user,
          product: c.product,
          quantity: c.quantity,
          price: c.product.price,
          ordered_at: stamp,
          payment: payment
        )
        c.destroy!
      end
    end
    [true, nil]
  end
end
