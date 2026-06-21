class ArticlesController < ApplicationController
  before_action :set_article, only: [:show,:edit,:update,:destroy]
  before_action :require_user, except: [:show,:index,:welcome]
  before_action :require_same_user, only: [:edit,:update,:destroy]

  def welcome
  end

  def show
    #debugger
    # to make article varaible available in views you need to make it a instance variable @article
    #@article = Article.find(params[:id])
  end

  def index 
    # @articles = Article.all
    @articles = Article.paginate(page: params[:page], per_page: 5)
  end

  def new
    #when going to new page , at first we will not have action object until we reach create action
    # the line action.errors will result in error since action is nil so creating here\
    @article = Article.new
  end

  def create
    #render plain: params[:article]
    #below works
    # @article = Article.new
    # @article.title = params[:article][:title]
    # @article.description = params[:article][:description]
    # @article.save

    #whitelisting
    @article = Article.new(article_params)
    @article.user = current_user
    if @article.save
      flash[:notice] = "Article was created succesfully"
      #redirect_to article_path(@article)
      redirect_to @article#shortcut 
    else
      render :new, status: :unprocessable_entity
    end
    #render plain: @article
    #render plain: @article.inspect
  end

  def edit
    #@article = Article.find(params[:id])
  end

  def update
    #@article = Article.find(params[:id])
    if @article.update(article_params)
      flash[:notice] = "Article was updated succesfully"
      redirect_to @article#shortcut 
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    #@article = Article.find(params[:id])
    @article.destroy
    redirect_to articles_path
  end

  private
  def set_article
    @article = Article.find(params[:id])
  end

  def article_params
    params.require(:article).permit(:title,:description)
  end

  def require_same_user
    if current_user != @article.user && !current_user.admin?
      flash[:alert] = 'You can only edit or delete your article'
      redirect_to @article
    end
  end

end