class AddGrandparentToParents < ActiveRecord::Migration[8.1]
  def change
    add_reference :parents, :grandparent, null: true, foreign_key: true
  end
end
