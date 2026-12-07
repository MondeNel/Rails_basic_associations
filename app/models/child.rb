# app/models/child.rb
class Child < ApplicationRecord
  belongs_to :parent

  validates :name, presence: true

  broadcasts_refreshes
end
