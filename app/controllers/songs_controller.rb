class SongsController < ApplicationController
  def index
    render json: Song.all
  end

  def show
    song = Song.find(params[:id])
    render json: song
  end

  def create
    song = Song.new(song_params)
    if song.save
      render json: song, status: :created
    else
      render json: { errors: song.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    song = Song.find(params[:id])
    if song.update(song_params)
      render json: song
    else
      render json: { errors: song.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    song = Song.find(params[:id])
    song.destroy
    head :no_content
  end

  private

  def song_params
    params.require(:song).permit(:title, :artist, :album, :user_id)
  end
end
