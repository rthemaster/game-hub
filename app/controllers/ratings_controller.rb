class RatingsController < ApplicationController
  layout false

  def index
    @ratings = Rating.all
  end

  def upvote
    @rating = Rating.find(params[:id])
    @rating.increment!(:positive_reviews)
    
    respond_to do |format|
      format.html { redirect_to ratings_path }
      format.json { render json: { 
        positive: @rating.positive_reviews, 
        negative: @rating.negative_reviews,
        good_percent: @rating.good_percentage,
        bad_percent: @rating.bad_percentage
      } }
    end
  end

  def downvote
    @rating = Rating.find(params[:id])
    @rating.increment!(:negative_reviews)
    
    respond_to do |format|
      format.html { redirect_to ratings_path }
      format.json { render json: { 
        positive: @rating.positive_reviews, 
        negative: @rating.negative_reviews,
        good_percent: @rating.good_percentage,
        bad_percent: @rating.bad_percentage
      } }
    end
  end
end
