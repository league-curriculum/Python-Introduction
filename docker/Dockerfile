# Multi-stage build for the Introduction to Python curriculum site.
#
#   Stage 1  build the Hugo site (extended Hugo; theme is vendored in the repo)
#   Stage 2  serve the static output with nginx
#
# The preview is served at the ROOT of its own domain, so baseURL is overridden
# here (GitHub Pages uses the /Python-Introduction/ subpath instead).

# ---- build ----
FROM hugomods/hugo:exts AS build
WORKDIR /src
COPY . .
RUN hugo --minify --gc --baseURL "https://intropy.jtlapp.net/"

# ---- serve ----
FROM nginx:1.27-alpine AS serve
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /src/public /usr/share/nginx/html
EXPOSE 80
