json.extract! task, :id, :title, :status, :priority, :due_on, :created_at, :updated_at
json.url task_url(task, format: :json)
