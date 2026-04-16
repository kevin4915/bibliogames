web: bundle exec rails server -p $PORT -e production
release: bundle exec rails db:migrate && bundle exec rails db:seed && bundle exec rails platforms:update_games_count
