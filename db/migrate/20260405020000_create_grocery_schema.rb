class CreateGrocerySchema < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :username, null: false
      t.string :password_digest, null: false
      t.string :name
      t.boolean :is_admin, null: false, default: false
      t.timestamps
    end
    add_index :users, :username, unique: true

    create_table :categories do |t|
      t.string :name, null: false
      t.boolean :is_deleted, null: false, default: false
      t.timestamps
    end

    create_table :products do |t|
      t.string :name, null: false
      t.float :price, null: false
      t.integer :quantity, null: false
      t.references :category, null: false, foreign_key: true
      t.integer :availability
      t.date :manufacturing_date, null: false
      t.boolean :is_deleted, null: false, default: false
      t.timestamps
    end

    create_table :carts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity, null: false
      t.timestamps
    end
    add_index :carts, [:user_id, :product_id], unique: true

    create_table :payments do |t|
      t.references :user, null: false, foreign_key: true
      t.float :amount, null: false
      t.datetime :payment_date_time, null: false
      t.timestamps
    end

    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity, null: false
      t.float :price, null: false
      t.string :ordered_at
      t.references :payment, null: false, foreign_key: true
      t.timestamps
    end
  end
end
