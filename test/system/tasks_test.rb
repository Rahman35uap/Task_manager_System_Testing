# This file is part of the Rails application System testing
# by user in automated system tests by capybara and selenium-webdriver.
require "application_system_test_case"

class TasksTest < ApplicationSystemTestCase
  setup do
    @task = tasks(:one)
  end

  test "visiting the index" do
    visit tasks_url
    assert_selector "h1", text: "Task List"
  end

  test "should create task" do
    visit tasks_url
    click_on "New Task"

    fill_in "Title", with: "Test Task Title"
    fill_in "Description", with: "Test task description"
    check "Completed"

    click_on "Create Task"
    assert_text "Task was successfully created"
    click_on "Back"
  end

  test "should update Task" do
    visit task_url(@task)
    click_on "Edit", match: :first

    fill_in "Title", with: "Updated Task Title"
    fill_in "Description", with: "Updated Description"
    check "Completed"

    click_on "Update Task"
    assert_text "Task was successfully updated"
    click_on "Back"
  end

  test "should destroy Task" do
    visit task_url(@task)
    
    # Rails 8 + Turbo: Override browser confirmation for testing
    page.execute_script("window.confirm = function() { return true; }")
    
    # Click the destroy button (confirmation will be auto-accepted)
    click_on "Destroy this task"
    
    # Wait for the redirect to complete
    sleep 0.5
    
    # Verify redirection to tasks index
    assert_current_path tasks_path
    # Verify success message  
    assert_text "Task was successfully destroyed"
  end
  test "should upload and remove file" do
    visit new_task_path

    fill_in "Title", with: "File Upload Task"
    attach_file "Attach Files", Rails.root.join("test/fixtures/files/sample.txt")
    click_on "Create Task"

    assert_text "Task was successfully created"
    assert_text "sample.txt"

    click_on "Edit"

    page.accept_confirm do
      click_on "Remove", match: :first
    end

    assert_no_text "sample.txt"
  end


end