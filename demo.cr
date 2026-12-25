# Command-line demo for ARA 4130 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4130"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4130.summary(lang)
puts Ara4130.privacy_note(lang)
puts
puts "== Ideas =="
Ara4130::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4130.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4130.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4130.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4130::Task.new("venue", true), Ara4130::Task.new("cake")]
guests = [Ara4130::Guest.new("Ana", 1, true), Ara4130::Guest.new("Bob", 1)]
moments = [Ara4130::Moment.new("19:00", "arrival"), Ara4130::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4130.tasks_done(tasks)}/#{tasks.size} (#{Ara4130.progress(Ara4130.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4130.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4130.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4130.budget_share(195.5, guests.size)}"
puts Ara4130.retrospective(moments, lang)
puts Ara4130.welcome("Allyson", lang)
