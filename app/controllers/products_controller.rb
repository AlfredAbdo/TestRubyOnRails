class ProductsController < ApplicationController
  allow_unauthenticated_access only: %i[ index show search ]

  before_action :set_product, only: %i[ show edit update destroy ]

  def index
    @products = Product.all

    # respond_to do |format|
    #   format.html
    #   format.json { render json: @products }
    #   format.xml { render xml: @products }
    # end
  end

  def show
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      flash[:notice] = "New product created: #{@product.name}"
      redirect_to @product
    else
      flash.now[:error] = "Error occurred when creating a product."
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @product.update(product_params)
      flash[:notice] = "Product updated: #{@product.name}"
      redirect_to @product
    else
      flash.now[:error] = "Error occurred when updating the product."
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to products_path, status: :see_other, turbo_action: "replace"
  end

  def search
    @query = params[:query]
    @products = Product.search_by_query(@query)
  end


  private
    def set_product
      @product = Product.find(params[:id])
    end

    def product_params
      params.expect(product: [ :name, :description, :featured_image, :inventory_count ])
    end
end
