FROM docker.io/jekyll/jekyll:latest
COPY / /srv/jekyll/
RUN bundle install && bundle exec jekyll build

FROM docker.io/library/httpd:latest
COPY --from=0 /srv/jekyll/_site/ /usr/local/apache2/htdocs/
