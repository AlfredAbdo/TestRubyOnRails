class Api::ProductsController < ApplicationController
  allow_unauthenticated_access only: %i[ index show search ]

  before_action :set_product, only: %i[ show update destroy ]

  def index
    @products = Product.all
    render json: @products
  end

  def show
    render json: @product
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      render json: {
        message: "Successfully created",
        product: @product
      }
    else
      render json: {
        message: "Error occurred: #{@product.errors.first}"
      }, status: :unprocessable_entity
    end
  end

  def update
    if @product.update(product_params)
      render json: {
        message: "Successfully updated",
        product: @product
      }
    else
      render json: {
        message: "Error occurred: #{@product.errors.first}"
      }, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
      render json: {
        message: "Successfully deleted",
        product: @product
      }
  end

  def search
    query = params[:query]
    if query == nil
      @products = Product.all
      render json: @products
    else
      @products = Product.search_by_query(query)
      render json: @products
    end
  end


  private
    def set_product
      @product = Product.find(params[:id])
    end

    def product_params
      params.expect(product: [ :name, :description, :featured_image, :inventory_count ])
    end
end
