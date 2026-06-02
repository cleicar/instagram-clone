class FeedController < ApplicationController
  def index
    @stories = Story.active
      .includes(user: { avatar_attachment: :blob })
      .order(expires_at: :desc)

    @posts = Post.includes(
      :user,
      { image_attachment: :blob },
      { user: { avatar_attachment: :blob } },
      { comments: { user: { avatar_attachment: :blob } } }
    ).order(published_at: :desc)
  end
end
