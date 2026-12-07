# app/models/grandparent.rb
class Grandparent < ApplicationRecord
  has_many :parents, dependent: :destroy
  has_many :children, through: :parents

  validates :name, presence: true

  broadcasts_refreshes
end
