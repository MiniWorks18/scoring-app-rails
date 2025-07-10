class WelcomeController < ApplicationController
  def index
    @players = Player.order(score: :desc)
    @leading_player = @players.first
    @player = Player.new
  end

  def create_player 
    @player = Player.new(player_params)
    if @player.save
      redirect_to root_path, notice: 'Player added successfully!'
    else 
      redirect_to root_path, alert: @player.errors.full_messages.join(', ')
    end
  end

  def delete_player
    @player = Player.find(params[:id])
    if @player.destroy
      redirect_to root_path, notice: 'Player deleted successfully!'
    else
      redirect_to root_path, alert: 'Failed to delete player.'
    end
  end

  def update_score
    @player = Player.find(params[:id])
    additional_score = params[:additional_score].to_i
    previous_score = @player.score
    new_score = previous_score + additional_score
    
    if @player.update(score: new_score)
      # Record the score change in history
      description = if additional_score > 0
                      "Added #{additional_score} points"
                    elsif additional_score < 0
                      "Removed #{additional_score.abs} points"
                    else
                      "No change"
                    end
      
      @player.score_histories.create!(
        score_change: additional_score,
        previous_score: previous_score,
        new_score: new_score,
        description: description
      )
      
      redirect_to root_path, notice: "#{@player.name}'s score updated successfully!"
    else
      redirect_to root_path, alert: 'Failed to update score.'
    end
  end

  def score_history
    @player = Player.find(params[:id])
    @score_histories = @player.score_histories.recent_first
    
    render json: {
      player_name: @player.name,
      current_score: @player.score,
      history: @score_histories.map do |history|
        {
          id: history.id,
          score_change: history.score_change,
          previous_score: history.previous_score,
          new_score: history.new_score,
          description: history.description,
          created_at: history.created_at.strftime("%m/%d/%Y %I:%M %p")
        }
      end
    }
  end


private

def player_params
  params.require(:player).permit(:name, :score)
end
end
