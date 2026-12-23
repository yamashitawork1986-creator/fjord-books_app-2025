# frozen_string_literal: true

class CommentsController < ApplicationController
  def create
    # 修正①：切り出したメソッドを呼び出す
    commentable = find_commentable

    attributes = comment_params
    comments = commentable.comments
    comment = comments.build(attributes)
    user = current_user
    comment.user = user

    result = comment.save

    # 修正②：取得したオブジェクトから戻り先を判断する
    is_book = commentable.is_a?(Book)
    commentable_id = commentable.id

    path = if is_book
             book_path(commentable_id)
           else
             report_path(commentable_id)
           end

    if result == true
      redirect_to path
    else
      redirect_to path, alert: 'コメントを保存できませんでした'
    end
  end

  def destroy
    login_user = current_user
    comments = login_user.comments
    id = params[:id]
    comment = comments.find(id)
    commentable = comment.commentable
    is_book = commentable.is_a?(Book)
    commentable_id = commentable.id
    path = if is_book
             book_path(commentable_id)
           else
             report_path(commentable_id)
           end
    result = comment.destroy

    if result
      redirect_to(path, status: :see_other)
    else
      redirect_to(path, status: :see_other, alert: 'コメントを削除できませんでした')
    end
  end

  private

  # 修正③：投稿先を取得するメソッド
  def find_commentable
    book_id = request.path_parameters[:book_id]

    if book_id
      commentable = Book.find(book_id)
    else
      report_id = request.path_parameters[:report_id]
      commentable = Report.find(report_id)
    end

    commentable
  end

  def comment_params
    data = params.require(:comment)
    data.permit(:body)
  end
end
