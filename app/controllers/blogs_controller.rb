class BlogsController < ApplicationController
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found

  def index
    limit = params.fetch(:limit, 10)
    render json: serialize_blog(Blog.all.limit(limit))
  end

  def show
    render json: serialize_blog(Blog.find(params[:id]))
  end

  def create
    @blog = Blog.new(blog_params)

    if @blog.save
      render json: serialize_blog(@blog), status: :created, location: @blog
    else
      render json: @blog.errors, status: :unprocessable_entity
    end
  end

  private

    def blog_params
      params.expect(blog: %i[title content])
    end

    def render_not_found
      head :not_found
    end

    def serialize_blog(blog_or_blogs)
      blog_or_blogs.as_json(only: %i[id title content])
    end
end
