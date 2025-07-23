class LearningPathsController < ApplicationController
  def create
    goal = Goal.find(params[:goal_id])
    path = @current_user.learning_paths.create(goal: goal)

    modules = [
      { title: "Week 1: HTML & CSS", content: "Learn basics of HTML and CSS" },
      { title: "Week 2: JavaScript", content: "Start with JS basics" },
      { title: "Week 3: Ruby", content: "Intro to Ruby programming" },
      { title: "Week 4: Rails", content: "Build a simple Rails app" }
    ]

    modules.each_with_index do |mod, index|
      path.learning_modules.create(mod.merge(week: index + 1))
    end

    render json: path, include: :learning_modules, status: :created
  end
end
