class CreateJobs < ActiveRecord::Migration[8.1]
  def change
    create_table :jobs do |t|
      t.string :title
      t.string :company
      t.text :description
      t.string :location
      t.string :salary_range
      t.string :job_type
      t.string :status
      t.datetime :posted_at

      t.timestamps
    end
  end
end
