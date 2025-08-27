# ReproducePatchOnRecovery

To start your Phoenix server:

* Run `mix setup` to install and setup dependencies
* Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

Ready to run in production? Please [check our deployment guides](https://hexdocs.pm/phoenix/deployment.html).

## Learn more

* Official website: https://www.phoenixframework.org/
* Guides: https://hexdocs.pm/phoenix/overview.html
* Docs: https://hexdocs.pm/phoenix
* Forum: https://elixirforum.com/c/phoenix-forum
* Source: https://github.com/phoenixframework/phoenix

# Reproduce Instructions 
1. start your server.
2. go to /a. 
3. disconnect and reconnect - wait for the recovery event to hit the server. 

## Current Behavior
Handle params (after recovering and push patching to /b) will reflect the new live action (b) while the client will not change its window location (remains /a).

## Expected Behavior 
Client window location reflects the url that I was push patching to.
