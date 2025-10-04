class TodosController < ApplicationController
  before_action :set_todo, only: [ :edit, :update, :destroy ]

  def index
    @period = params[:period]
    @filter = params[:filter]

    @todos = Todo.all
    if @filter == "upcoming"
      @todos = @todos.upcoming
    else
      @todos = @todos.order(created_at: :desc)
    end

    if @period.present? && Todo.time_periods.key?(@period)
      # filter by enum value
      @todos = @todos.where(time_period: Todo.time_periods[@period])
    end
  end

  def new
    @todo = Todo.new
  end

  def create
    @todo = Todo.new(todo_params)
    if @todo.save
      redirect_to todos_path, notice: "Todo created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @todo.update(todo_params)
      redirect_to todos_path, notice: "Todo updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @todo.destroy
    redirect_to todos_path, notice: "Todo deleted successfully"
  end

  private

  def set_todo
    @todo = Todo.find(params[:id])
  end

  def todo_params
    params.require(:todo).permit(:title, :description, :completed, :due_at, :time_period)
  end
end
