class TodosController < ApplicationController
  before_action :set_todo, only: [ :show, :edit, :update, :destroy ]

  def index
    # keep any existing filter logic you added; default to all todos
    @todos = Todo.all
    if params[:filter] == "upcoming"
      @todos = @todos.upcoming
    end

    if params[:period].present?
      if Todo.time_periods.key?(params[:period])
        @todos = @todos.where(time_period: Todo.time_periods[params[:period]])
      end
    end
  end

  def show
  end

  def new
    @todo = Todo.new
  end

  def edit
  end

  def create
    @todo = Todo.new(todo_params)

    if @todo.save
      redirect_to todo_url(@todo), notice: "Todo was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @todo.update(todo_params)
      redirect_to todo_url(@todo), notice: "Todo was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @todo.destroy
    redirect_to todos_url, notice: "Todo was successfully destroyed."
  end

  private

  def set_todo
    # use find so the test receives a 404 when the record truly doesn't exist,
    # and so valid fixture ids are loaded correctly.
    @todo = Todo.find(params[:id])
  end

  def todo_params
    params.require(:todo).permit(:title, :description, :completed, :due_at, :time_period)
  end
end
