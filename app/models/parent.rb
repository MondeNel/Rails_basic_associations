# app/models/parent.rb
class Parent < ApplicationRecord
  belongs_to :grandparent, optional: true
  has_many :children, dependent: :destroy

  validates :name, presence: true

  broadcasts_refreshes
end
