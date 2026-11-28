class EpssController < ApplicationController
  before_action :set_eps, only: [:show, :edit, :update, :destroy]

  def index
      @epss = Epss.all.order(year: :desc, quarter: :desc, name: :asc)
  end

  def show
  end

  def new
    @eps = Epss.new
  end

  def edit
  end

  def create
    @eps = Epss.new(eps_params)

    respond_to do |format|
      if @eps.save
        format.html { redirect_to @eps, notice: 'Eps was successfully created.' }
        format.json { render :show, status: :created, location: @eps }
      else
        format.html { render :new }
        format.json { render json: @eps.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @eps.update(eps_params)
        format.html { redirect_to @eps, notice: 'Eps was successfully updated.' }
        format.json { render :show, status: :ok, location: @eps }
      else
        format.html { render :edit }
        format.json { render json: @eps.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @eps.destroy
    respond_to do |format|
      format.html { redirect_to epss_url, notice: 'Eps was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private
    def set_eps
      @eps = Epss.find(params[:id])
    end

    def eps_params
      params.require(:eps).permit(:name, :year, :quarter, :q_amt, :y_amt, :aq_amt, :ay_amt, :q_eps, :y_eps, :aq_eps, :ay_eps, :ticker_id, :publish_date)
    end
end