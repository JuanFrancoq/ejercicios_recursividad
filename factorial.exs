defmodule Factorial do
  # Módulo para calcular el factorial de un número usando recursividad.
  #
  # Tipo de recursividad implementada:
  # - Directa: la función `calcular/1` se llama a sí misma directamente.
  # - Lineal: en cada llamada solo se invoca una nueva llamada recursiva.
  # - No de Cola: la llamada recursiva no es la última operación,
  #   ya que primero se multiplica `numero * calcular(numero-1)`.

  # Caso base:
  # El factorial de 0 se define como 1.
  def calcular(0) do
    1
  end

  # Caso recursivo:
  # Si el número es mayor que 0, se multiplica el número por el factorial de (n-1).
  #
  # Ejemplo:
  # calcular(5) = 5 * calcular(4)
  #             = 5 * (4 * calcular(3))
  #             = ...
  def calcular(numero) when numero > 0 do
    numero * calcular(numero - 1)
  end

  # Caso para números negativos:
  # Retorna un mensaje de error ya que el factorial no está definido para negativos.
  def calcular(numero) when numero < 0 do
    "error"
  end

  # Función principal que solicita un número al usuario,
  # calcula su factorial e imprime el resultado.
  def main() do
    numero = IO.gets("Ingrese un número entero positivo: ")
             |> String.trim()
             |> String.to_integer()

    resultado = calcular(numero)

    IO.inspect("El número factorial de #{numero}, es #{resultado}")
  end
end

# Llamada principal al programa
Factorial.main()
