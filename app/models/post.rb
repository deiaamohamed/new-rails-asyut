class Post < ApplicationRecord
  validates :title, presence: true
  validates :content, presence: true

  # One-to-Many: A post belongs to a creator (User)
  belongs_to :creator, class_name: "User", foreign_key: :creator_id, optional: true

  # Many-to-Many: A post can have many editors (Users) through PostEditor join model
  has_many :post_editors, dependent: :destroy
  has_many :editors, through: :post_editors, source: :editor
end
