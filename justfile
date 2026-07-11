# Justfile for the Introduction to Python curriculum site.
# Run `just` to list recipes, `just dev` to start the dev server.

# Bind address and port for the local server.
host := "localhost"
port := "1313"

# List available recipes.
default:
    @just --list

# Start the Hugo development server with live reload and drafts.
# baseURL is overridden to the root so the site serves at http://host:port/
# instead of the /Python-Introduction/ subpath used by GitHub Pages.
dev:
    hugo server --bind {{host}} --port {{port}} --baseURL "http://{{host}}:{{port}}/" --buildDrafts --buildFuture --disableFastRender

# Build the static site into public/ (matches the Docker build flags).
build:
    hugo --minify --gc

# Remove generated output and caches.
clean:
    rm -rf public resources .hugo_build.lock
