# frozen_string_literal: true

class ReportsController < ApplicationController
  def index
    @reports = Report.all
  end

  def show
    @report = Report.find(params[:id])
    @comment = Comment.new
    @comments = @report.comments
  end

  def new
    @report = Report.new
  end

  def create
    @report = Report.new(report_params)
    @report.user = current_user

    if @report.save
      redirect_to reports_path
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
    user = current_user
    reports = user.reports
    id = params[:id]
    @report = reports.find(id)
  end

  def update
    user = current_user
    reports = user.reports
    id = params[:id]
    @report = reports.find(id)
    attributes = report_params
    result = @report.update(attributes)

    if result == true
      path = report_path(id)
      redirect_to path
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    user = current_user
    reports = user.reports
    id = params[:id]
    @report = reports.find(id)

    # result =@report.destroy
    # path = reports_path
    # redirect_to path,status: 303

    result = @report.destroy

    if result
      path = reports_path
      redirect_to path, status: :see_other
    else
      render :show, status: :unprocessable_content
    end
  end

  private

  def report_params
    params.require(:report).permit(:title, :body)
  end
end
