# Command-line demo for ARA 4090 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4090"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4090.summary(lang)
puts Ara4090.privacy_note(lang)
puts
puts "== Ideas =="
Ara4090::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4090.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4090.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4090.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4090::Task.new("venue", true), Ara4090::Task.new("cake")]
guests = [Ara4090::Guest.new("Ana", 1, true), Ara4090::Guest.new("Bob", 1)]
moments = [Ara4090::Moment.new("19:00", "arrival"), Ara4090::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4090.tasks_done(tasks)}/#{tasks.size} (#{Ara4090.progress(Ara4090.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4090.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4090.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4090.budget_share(195.5, guests.size)}"
puts Ara4090.retrospective(moments, lang)
puts Ara4090.welcome("Allyson", lang)
