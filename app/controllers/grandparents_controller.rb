class GrandparentsController < ApplicationController
  def index
    @grandparents = Grandparent.all
  end

  def show
    @grandparent = Grandparent.find(params[:id])
  end

  def new
    @grandparent = Grandparent.new
  end

  def create
    @grandparent = Grandparent.new(grandparent_params)

    if @grandparent.save
      redirect_to @grandparent, notice: "Grandparent was successfully created."
    else
      # status: :unprocessable_entity tells Turbo Drive to show the form errors
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @grandparent = Grandparent.find(params[:id])
  end

  def update
    @grandparent = Grandparent.find(params[:id])

    if @grandparent.update(grandparent_params)
      redirect_to @grandparent, notice: "Grandparent was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @grandparent = Grandparent.find(params[:id])
    @grandparent.destroy

    # status: :see_other tells Turbo Drive to cleanly follow the redirect after deleting
    redirect_to grandparents_path, notice: "Grandparent was successfully deleted.", status: :see_other
  end

  private

  def grandparent_params
    params.require(:grandparent).permit(:name, :age)
  end
end
