# This file is part of the Rails application Unit testing 
# where data validation is being done by minitest tool.
require "test_helper"

class TaskTest < ActiveSupport::TestCase
  # Test fixtures are defined in test/fixtures/tasks.yml
  
  test "should be valid with valid attributes" do
    task = Task.new(title: "Test Task", description: "Test Description", completed: false)
    assert task.valid?
  end

  test "should require title" do
    task = Task.new(description: "Test Description", completed: false)
    assert_not task.valid?
    assert_includes task.errors[:title], "can't be blank"
  end

  test "should allow task without description" do
    task = Task.new(title: "Test Task", completed: false)
    assert task.valid?
  end

  test "should not allow title longer than 100 characters" do
    long_title = "a" * 101
    task = Task.new(title: long_title, description: "Test Description", completed: false)
    assert_not task.valid?
    assert_includes task.errors[:title], "is too long (maximum is 100 characters)"
  end

  test "completed should default to false" do
    task = Task.new(title: "Test Task", description: "Test Description")
    assert_equal false, task.completed
  end

  test "should be able to mark task as completed" do
    task = tasks(:one)
    task.completed = true
    assert task.save
    assert task.completed
  end

  test "should be able to mark task as incomplete" do
    task = tasks(:one)
    task.completed = false
    assert task.save
    assert_not task.completed
  end

  test "should save task with all attributes" do
    task = Task.new(
      title: "New Task",
      description: "New Description", 
      completed: true
    )
    assert task.save
    assert_equal "New Task", task.title
    assert_equal "New Description", task.description
    assert task.completed
  end
  test "should reject unsupported file type" do
    task = Task.new(title: "File Test", completed: false)
    file = fixture_file_upload("files/invalid.exe", "application/x-msdownload")
    task.files.attach(file)
    assert_not task.valid?
    assert_match /unsupported content type/, task.errors[:files].first
  end

  test "should reject oversized file" do
    task = Task.new(title: "Big File Test", completed: false)
    big_file = fixture_file_upload("files/big_dummy.txt", "text/plain")
    task.files.attach(big_file)
    task.files.first.define_singleton_method(:byte_size) { 30.megabytes } # simulate size
    assert_not task.valid?
    assert_match /too large/, task.errors[:files].first
  end

end