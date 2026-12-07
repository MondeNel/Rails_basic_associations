class ChildrenController < ApplicationController
  # Show one child
  def show
    @child = Child.find(params[:id])
  end

  # Render form for a new child belonging to a parent
  def new
    @parent = Parent.find(params[:parent_id])
    @child = @parent.children.new
  end

  # Save the new child to the database
  def create
    @parent = Parent.find(params[:parent_id])
    @child = @parent.children.new(child_params)

    if @child.save
      redirect_to @child, notice: "Child was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Render the form to edit an existing child
  def edit
    @child = Child.find(params[:id])
  end

  # Save changes to the database
  def update
    @child = Child.find(params[:id])

    if @child.update(child_params)
      redirect_to @child, notice: "Child was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Delete the child and return to its parent's page
  def destroy
    @child = Child.find(params[:id])
    parent = @child.parent
    @child.destroy

    redirect_to parent, notice: "Child was successfully deleted.", status: :see_other
  end

  private

  # Only allow trusted form fields
  def child_params
    params.require(:child).permit(:name, :age)
  end
end
