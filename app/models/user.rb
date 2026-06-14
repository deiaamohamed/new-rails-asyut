class User < ApplicationRecord
  validates :name, presence: true
  validates :DOB, presence: true
  validates :email, presence: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" },
                    uniqueness: true
  validates :phone_number, presence: true

  # One-to-Many: A user (as creator) can have many posts
  has_many :posts, foreign_key: :creator_id, dependent: :nullify

  # Many-to-Many: A user can be an editor of many posts (through PostEditor join model)
  has_many :post_editors, foreign_key: :user_id, dependent: :destroy
  has_many :edited_posts, through: :post_editors, source: :post
end
