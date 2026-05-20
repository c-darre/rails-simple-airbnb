class FlatsController < ApplicationController
  before_action :set_flat, only: [:show, :edit, :update, :destroy]
  def index
    if params[:query].present?
      # On cherche les appartements dont le nom ressemble à la recherche (insensible à la casse avec ILIKE pour Postgres/SQLite)
      @flats = Flat.where("name LIKE ?", "%#{params[:query]}%")
    else
      # S'il n'y a pas de recherche, on affiche tout
      @flats = Flat.all
    end
  end

  def show
  end

  def new
    @flat = Flat.new
  end

  def create
    @flat = Flat.new(flat_params)
    if @flat.save
      redirect_to flats_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @flat.update(flat_params)
      redirect_to flat_path(@flat)
    else
      render :edit, status: :uprocessable_entity
    end
  end

  def destroy
  @flat.destroy
  redirect_to flat_path, status: :see_other
  end

private

  def set_flat
    @flat = Flat.find(params[:id])
  end

  def flat_params
    params.require(:flat).permit(:name, :address, :description, :price_per_night, :number_of_guests, :picture_url)
  end
end
