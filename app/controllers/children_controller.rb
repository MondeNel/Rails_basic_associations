class ChildrenController < ApplicationController
  # List all children
  def index
    @children = Child.all

     respond_to do |format|
        format.html # index.html.erb
        format.xml  { render xml: @children }
        format.json { render json: @children }
      end
  end

  # Show one child
  def show
    @child = Child.find(params[:id])
  end

  # Render form (under a parent if provided, or with a parent dropdown)
  def new
    if params[:parent_id]
      @parent = Parent.find(params[:parent_id])
      @child = @parent.children.new
    else
      @child = Child.new
    end
  end

  # Save the new child to the database
  def create
    if params[:parent_id]
      @parent = Parent.find(params[:parent_id])
      @child = @parent.children.new(child_params)
    else
      @child = Child.new(child_params)
    end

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
    params.require(:child).permit(:name, :age, :parent_id)
  end
end
