class ScoresController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create] # Simplified for game submissions, but using fetch with token is better

  def index
    # Get top 5 scores per game
    @scores = if params[:game_key]
      Score.where(game_key: params[:game_key]).order(value: :desc).limit(5)
    else
      Score.all.order(value: :desc)
    end

    render json: @scores
  end

  def create
    @score = Score.new(score_params)
    if @score.save
      render json: @score, status: :created
    else
      render json: @score.errors, status: :unprocessable_entity
    end
  end

  private

  def score_params
    params.require(:score).permit(:game_key, :player_name, :value)
  end
end
