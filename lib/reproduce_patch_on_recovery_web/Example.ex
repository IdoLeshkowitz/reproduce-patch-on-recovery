defmodule ReproducePatchOnRecoveryWeb.Example do
  use Phoenix.LiveView

  use Phoenix.VerifiedRoutes,
    endpoint: ReproducePatchOnRecoveryWeb.Endpoint,
    router: ReproducePatchOnRecoveryWeb.Router

  def mount(_params, _session, socket) do
    socket = assign(socket, :form, to_form(%{}, id: "my_form", as: "my_form"))
    {:ok, socket}
  end

  def handle_params(params, _uri, socket) do
    dbg({"handle params", params, socket.assigns.live_action})
    {:noreply, socket}
  end

  def handle_event("patch", _, socket) do
    dbg("patching to b")

    socket =
      push_patch(socket, to: ~p"/b?#{[time: Time.to_iso8601(Time.utc_now())]}")

    {:noreply, socket}
  end

  def render(assigns) do
    ~H"""
    <div class="p-8 max-w-4xl mx-auto">
      <.form for={@form} phx-change="patch">
        <input name={@form[:field].name} id={@form[:field].id} class="border-zinc-900 border" />
      </.form>
    </div>
    """
  end
end
