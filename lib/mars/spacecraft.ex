defmodule Mars.Spacecraft do
  alias Funx.Optics.{Iso, Lens}

  defstruct [:id, :thrusters, :navigation]

  def thrusters_impulse_lens, do: Lens.path([:thrusters, :impulse])

  def thruster_impulse_ns_lens do
    Lens.compose([
      thrusters_impulse_lens(),
      Iso.as_lens(Impulse.impulse_iso())
    ])
  end
end
