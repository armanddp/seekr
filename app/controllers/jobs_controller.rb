class JobsController < ApplicationController
  def index
    @jobs = Job.open_jobs
  end

  def show
    @job = Job.find(params[:id])
  end

  def new
    @job = Job.new
  end

  def create
    @job = Job.new(job_params)
    @job.posted_at = Time.current
    @job.status = "open"

    if @job.save
      redirect_to @job, notice: "Job posted successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def job_params
    params.require(:job).permit(:title, :company, :description, :location, :salary_range, :job_type)
  end
end
