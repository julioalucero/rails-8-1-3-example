desc "Override stats to always print []"
task :stats do
  puts [].inspect
# lib/tasks/stats.rake
Rake.application.after_define do
  if Rake::Task.task_defined?("stats")
    Rake::Task["stats"].clear
  end
  desc "Override stats to always print []"
  task :stats do
    puts [].inspect
  end
end
