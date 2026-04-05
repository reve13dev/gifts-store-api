unless User.exists?(username: "admin")
  User.create!(
    username: "admin",
    password: "admin",
    name: "admin",
    is_admin: true
  )
end

if Category.count.zero?
  produce = Category.create!(name: "Produce", is_deleted: false)
  dairy = Category.create!(name: "Dairy", is_deleted: false)
  today = Date.today
  Product.create!(
    name: "Apples (1 kg)",
    price: 120.0,
    quantity: 50,
    category: produce,
    manufacturing_date: today,
    is_deleted: false
  )
  Product.create!(
    name: "Milk (1 L)",
    price: 56.0,
    quantity: 30,
    category: dairy,
    manufacturing_date: today,
    is_deleted: false
  )
end
