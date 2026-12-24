# Command-line demo for ARA 4009 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4009"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4009.summary(lang)
puts Ara4009.privacy_note(lang)
puts
puts "== Ideas =="
Ara4009::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4009.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4009.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4009.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4009::Task.new("venue", true), Ara4009::Task.new("cake")]
guests = [Ara4009::Guest.new("Ana", 1, true), Ara4009::Guest.new("Bob", 1)]
moments = [Ara4009::Moment.new("19:00", "arrival"), Ara4009::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4009.tasks_done(tasks)}/#{tasks.size} (#{Ara4009.progress(Ara4009.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4009.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4009.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4009.budget_share(195.5, guests.size)}"
puts Ara4009.retrospective(moments, lang)
puts Ara4009.welcome("Allyson", lang)
