defmodule Identicon do
  defp input() do
    input = IO.gets("Input the name: ")

    trimmed_input = String.trim(input)

    case trimmed_input do
      "" ->
        IO.puts("The input is empty or just whitespace.")
        input()

      valid_string ->
        valid_string
    end
  end

  defp hash_input(data) do
    hashed = :crypto.hash(:md5, data)

    IO.puts("Hashed string: #{Base.encode16(hashed, case: :lower)}")

    %Identicon.Image{hex: :binary.bin_to_list(hashed)}
  end

  defp pick_color(%Identicon.Image{hex: [r, g, b | _tail]} = image) do
    %Identicon.Image{image | color: [r, g, b]}
  end

  defp generate_grid(%Identicon.Image{hex: hex}) do
    Enum.chunk_every(hex, 3, 3, :discard)
  end

  def main() do
    input()
    |> hash_input()
    |> pick_color()
  end
end
