class ParentsController < ApplicationController
  # List all parents
  def index
    @parents = Parent.all
  end

  # Show one parent
  def show
    @parent = Parent.find(params[:id])
  end

  # Render form (under a grandparent if provided, or standalone)
  def new
    if params[:grandparent_id]
      @grandparent = Grandparent.find(params[:grandparent_id])
      @parent = @grandparent.parents.new
    else
      @parent = Parent.new
    end
  end

  # Save the new parent to the database
  def create
    if params[:grandparent_id]
      @grandparent = Grandparent.find(params[:grandparent_id])
      @parent = @grandparent.parents.new(parent_params)
    else
      @parent = Parent.new(parent_params)
    end

    if @parent.save
      redirect_to @parent, notice: "Parent was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Render the form to edit an existing parent
  def edit
    @parent = Parent.find(params[:id])
  end

  # Save changes to the database
  def update
    @parent = Parent.find(params[:id])

    if @parent.update(parent_params)
      redirect_to @parent, notice: "Parent was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Delete the parent and redirect back to its grandparent or the parents list
  def destroy
    @parent = Parent.find(params[:id])
    grandparent = @parent.grandparent
    @parent.destroy

    if grandparent
      redirect_to grandparent, notice: "Parent was successfully deleted.", status: :see_other
    else
      redirect_to parents_path, notice: "Parent was successfully deleted.", status: :see_other
    end
  end

  private

  # Only allow trusted form fields
  def parent_params
    params.require(:parent).permit(:name, :age, :grandparent_id)
  end
end
