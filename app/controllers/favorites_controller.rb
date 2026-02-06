class FavoritesController < ApplicationController

  # def create
  #   current_user.favorites.create(blog_id: params[:blog_id])
  #   respond_to do |format|
  #     format.js
  #   end
  # end
  
  def create
    @blog = Blog.find(params[:blog_id])
    current_user.favorites.create(blog: @blog)

    respond_to do |format|
      format.js
    end
  end

  # def destroy
  #   current_user.favorites.find_by(id: params[:id]).destroy
  #   respond_to do |format|
  #     format.js
  #   end
  # end

  def destroy
    @blog = Blog.find(params[:blog_id])
    favorite = current_user.favorites.find_by(blog: @blog)
    favorite.destroy if favorite

    respond_to do |format|
      format.js
    end
  end
end
