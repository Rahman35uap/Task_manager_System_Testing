# This file is part of the Rails application Functionality testing(Partial Integration testing)
# where HTTP Response and other CRUD functionality checking is being done by capybara.
require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @task = tasks(:one)
  end

  test "should get index" do
    get tasks_url
    assert_response :success
    assert_select "h1", "Task List"
  end

  test "should show task" do
    get task_url(@task)
    assert_response :success
    assert_select "h1", text: /Task/i
  end

  test "should create task with valid params" do
    assert_difference("Task.count", 1) do
      post tasks_url, params: { task: { title: "New from test", description: "desc", completed: false } }
    end
    assert_redirected_to task_url(Task.last)
    follow_redirect!
    # After create, we're on show page which has "Task Details" heading
    assert_select "h1", text: "Task Details"
    # Also verify the task data is displayed
    assert_select "td", text: "New from test"
  end

  test "should not create task with invalid params" do
    assert_no_difference("Task.count") do
      post tasks_url, params: { task: { title: "", description: "desc" } }
    end
    assert_response :unprocessable_entity
    # Optionally check for error message in body
    assert_select ".field_with_errors", /Title/
  end

  test "should update task" do
    patch task_url(@task), params: { task: { title: "Updated Title" } }
    assert_redirected_to task_url(@task)
    @task.reload
    assert_equal "Updated Title", @task.title
  end

  test "should destroy task" do
    assert_difference("Task.count", -1) do
      delete task_url(@task)
    end
    assert_redirected_to tasks_url
  end
  test "should purge a specific attachment" do
    file = fixture_file_upload("sample.txt", "text/plain")
    @task.files.attach(file)
    @task.save!

    assert @task.files.attached?, "File should be attached before purge"

    attachment = @task.files.first

    assert_difference("@task.files.count", -1) do
      delete purge_attachment_task_path(@task, attachment.id)
    end

    @task.reload
    assert_not @task.files.attached?, "File should be purged"
  end


end