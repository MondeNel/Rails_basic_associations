class Parent < ApplicationRecord
  belongs_to :grandparent, optional: true
  has_many :children, dependent: :destroy # when a parent gets deleted, all the children of that parent would also be deleted

  validates :name, presence: true
end
