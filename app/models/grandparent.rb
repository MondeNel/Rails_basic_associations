class Grandparent < ApplicationRecord
  has_many :parents, dependent: :destroy # this would delete the associated parent objects with its proprties that are tied to this model
  has_many :children, through: :parents

  validates :name, presence: true
end
