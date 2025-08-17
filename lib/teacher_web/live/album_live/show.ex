defmodule TeacherWeb.AlbumLive.Show do
  use TeacherWeb, :live_view

  alias Teacher.Recordings

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@album.title} by {@album.artist}
        <:subtitle>Released {@album.year}</:subtitle>
        <:actions>
          <.button navigate={~p"/"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/albums/#{@album}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit album
          </.button>
        </:actions>
      </.header>

      <div class="mt-4 max-w-none">
        <p id="summary-preview-" class="leading-relaxed">
          {String.slice(@album.summary, 0, 100)}...
        </p>
        <p id="summary-full" class="leading-relaxed hidden">
          {@album.summary}
        </p>
      </div>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    album = Recordings.get_album!(id)

    {:ok,
     socket
     |> assign(:page_title, album.title)
     |> assign(:album, album)}
  end
end
