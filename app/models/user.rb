class User < ApplicationRecord
  has_secure_password

  has_many :carts, dependent: :destroy
  has_many :payments, dependent: :destroy
  has_many :orders, dependent: :destroy

  validates :username, presence: true, uniqueness: true
end
