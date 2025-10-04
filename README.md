# 🚀 Ruby on Rails — Todo App

This is a small Rails app that demonstrates a simple Todo list with CRUD operations. The app uses Tailwind CSS via the `tailwindcss-rails` gem for styling and the Rails asset pipeline for serving the compiled CSS. 🎨

Quick overview

- ✅ Ruby on Rails app (Rails 7+)
- ✨ Tailwind CSS provided by `tailwindcss-rails`
- 📝 Simple `Todo` resource with index/new/create/edit/update/destroy

Prerequisites

- 💎 Ruby (use the version in the project's `.ruby-version` if present)
- 📦 Bundler
- 🧰 Node.js / npm is not strictly required because `tailwindcss-rails` ships a Ruby-backed build, but having Node can be helpful for other JS tooling.

Setup

1.  Install gems:

    ```bash
    bundle install
    ```

2.  Create and migrate the database:

    ```bash
    bin/rails db:create db:migrate
    ```

3.  (Optional) Seed the database:

    ```bash
    bin/rails db:seed
    ```

Tailwind CSS 🎨

- This project uses `tailwindcss-rails`, which compiles Tailwind into `app/assets/builds/tailwind.css`.
- To build the CSS once:

  ```bash
  bin/rails tailwindcss:build
  ```

- For development, run the watcher so CSS rebuilds on change:

  ```bash
  bin/rails tailwindcss:watch
  ```

Routes and root 🛣️

- The app exposes a resourceful `todos` route. You can list the routes with:

  ```bash
  bin/rails routes
  ```

- The root path is set to the Todos index (`/` → `todos#index`).

Running the app ▶️

```bash
bin/rails server
# then open http://localhost:3000
```

Notes and troubleshooting ⚠️

- If you still see the Rails welcome page at `http://localhost:3000`:
  - 🔁 Ensure the server was restarted after editing `config/routes.rb` (the root route must be defined).
  - 🛠️ Rebuild Tailwind with `bin/rails tailwindcss:build` (or run the watch command).
  - ♻️ Clear the browser cache or try an incognito window.

- If CSS utilities appear missing or outdated:
  - 🔍 Confirm `app/assets/builds/tailwind.css` exists and is up to date.
  - 🧯 Run `bin/rails tailwindcss:watch` in development or `bin/rails tailwindcss:build` before starting the server.

- If you are running the app inside Docker, make sure the container runs the tailwind build/watch or that `app/assets/builds` is mounted from the host.

Testing ✅

- To run the test suite (if present):

  ```bash
  bin/rails test
  ```

Further improvements (suggested) 💡

- ➕ Add a small navigation/header partial to `app/views/layouts/application.html.erb`.
- 🧪 Add system tests to assert the index page renders and CRUD works.
- 🔁 Add CI steps to build Tailwind CSS and run tests.


