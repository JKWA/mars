defmodule ImpulseTest do
  use ExUnit.Case, async: true

  alias Funx.Optics.{Iso, Lens}

  describe "impulse_iso" do
    test "converts LbfSeconds to NewtonSeconds" do
      lbf = %LbfSeconds{value: Rational.from_integer(100)}

      newton = Iso.view(lbf, Impulse.impulse_iso())

      assert %NewtonSeconds{value: %Rational{}} = newton
    end

    test "100 LbfSeconds equals approximately 444.822 NewtonSeconds" do
      lbf = %LbfSeconds{value: Rational.from_integer(100)}

      newton = Iso.view(lbf, Impulse.impulse_iso())

      float_value =
        newton
        |> Lens.view!(Impulse.value_lens())
        |> Rational.to_float()

      assert_in_delta float_value, 444.822, 0.001
    end

    test "review reverses view back to original value" do
      lbf = %LbfSeconds{value: Rational.from_integer(100)}

      newton = Iso.view(lbf, Impulse.impulse_iso())
      result = Iso.review(newton, Impulse.impulse_iso())

      assert %LbfSeconds{value: %Rational{num: 100, den: 1}} = result
    end
  end

  describe "value_lens with Lens.over!/3" do
    test "updates LbfSeconds internal value" do
      lbf = %LbfSeconds{value: Rational.from_integer(100)}

      add_ten = fn n ->
        Rational.add(n, Rational.from_integer(10))
      end

      result = Lens.over!(lbf, Impulse.value_lens(), add_ten)

      assert %LbfSeconds{value: %Rational{num: 110, den: 1}} = result
    end

    test "updates NewtonSeconds internal value" do
      lbf = %LbfSeconds{value: Rational.from_integer(100)}
      newton = Iso.view(lbf, Impulse.impulse_iso())

      add_ten = fn n ->
        Rational.add(n, Rational.from_integer(10))
      end

      newton_10 = Lens.over!(newton, Impulse.value_lens(), add_ten)

      float_value =
        newton_10
        |> Lens.view!(Impulse.value_lens())
        |> Rational.to_float()

      # 444.822 + 10 = 454.822
      assert_in_delta float_value, 454.822, 0.001
    end
  end

  describe "lbf_seconds_to_newton_seconds_iso" do
    test "converts raw rational values between units" do
      lbf_value = Rational.from_integer(100)

      newton_value = Iso.view(lbf_value, Impulse.lbf_seconds_to_newton_seconds_iso())

      assert_in_delta Rational.to_float(newton_value), 444.822, 0.001
    end

    test "review reverses the conversion" do
      lbf_value = Rational.from_integer(100)
      iso = Impulse.lbf_seconds_to_newton_seconds_iso()

      newton_value = Iso.view(lbf_value, iso)
      result = Iso.review(newton_value, iso)

      assert result == lbf_value
    end
  end
end
