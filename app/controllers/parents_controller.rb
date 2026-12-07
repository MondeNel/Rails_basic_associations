class ParentsController < ApplicationController
  def index
    @parents = Parent.all
  end

  def show
    @parent = Parent.find(params[:id])
  end

  def new
    if params[:grandparent_id]
      @grandparent = Grandparent.find(params[:grandparent_id])
      @parent = @grandparent.parents.new
    else
      @parent = Parent.new
    end
  end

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

  def edit
    @parent = Parent.find(params[:id])
  end

  def update
    @parent = Parent.find(params[:id])

    if @parent.update(parent_params)
      redirect_to @parent, notice: "Parent was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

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

  def parent_params
    params.require(:parent).permit(:name, :age, :grandparent_id)
  end
end
