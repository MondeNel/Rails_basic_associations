class GrandparentsController < ApplicationController
  # List all grandparents
  def index
    @grandparents = Grandparent.all
  end

  # Show one grandparent
  def show
    @grandparent = Grandparent.find(params[:id])
  end

  # Render the form for a new grandparent
  def new
    @grandparent = Grandparent.new
  end

  # Save the new grandparent to the database
  def create
    @grandparent = Grandparent.new(grandparent_params)

    if @grandparent.save
      redirect_to @grandparent, notice: "Grandparent was successfully created."
    else
      # Re-render form with errors for Turbo Drive
      render :new, status: :unprocessable_entity
    end
  end

  # Render the form to edit an existing grandparent
  def edit
    @grandparent = Grandparent.find(params[:id])
  end

  # Save changes to the database
  def update
    @grandparent = Grandparent.find(params[:id])

    if @grandparent.update(grandparent_params)
      redirect_to @grandparent, notice: "Grandparent was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Delete the grandparent and return to the list
  def destroy
    @grandparent = Grandparent.find(params[:id])
    @grandparent.destroy

    # Use :see_other so Turbo Drive follows the redirect cleanly
    redirect_to grandparents_path, notice: "Grandparent was successfully deleted.", status: :see_other
  end

  private

  # Only allow trusted form fields
  def grandparent_params
    params.require(:grandparent).permit(:name, :age)
  end
end
