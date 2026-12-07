class ChildrenController < ApplicationController
  def show
    @child = Child.find(params[:id])
  end

  def new
    @parent = Parent.find(params[:parent_id])
    @child = @parent.children.new
  end

  def create
    @parent = Parent.find(params[:parent_id])
    @child = @parent.children.new(child_params)

    if @child.save
      redirect_to @child, notice: "Child was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @child = Child.find(params[:id])
  end

  def update
    @child = Child.find(params[:id])

    if @child.update(child_params)
      redirect_to @child, notice: "Child was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @child = Child.find(params[:id])
    parent = @child.parent
    @child.destroy

    redirect_to parent, notice: "Child was successfully deleted.", status: :see_other
  end

  private

  def child_params
    params.require(:child).permit(:name, :age)
  end
end
