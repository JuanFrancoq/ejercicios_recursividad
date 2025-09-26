defmodule Reservas do
  # Módulo para calcular el total de días reservados a partir de una lista de reservas.
  #
  # Tipo de recursividad implementada:
  # - Directa: la función `dias_reservados/1` se llama a sí misma directamente.
  # - Lineal: en cada llamada solo se hace una nueva llamada recursiva.
  # - No de Cola: la llamada recursiva no es la última operación,
  #   ya que primero se suma `head[:dias] + dias_reservados(tail)`.

  # Caso base:
  # Si la lista está vacía ([]), el total de días reservados es 0.
  def dias_reservados([]) do
    0
  end

  # Caso recursivo:
  # Se toma el valor de la clave :dias del primer elemento (head)
  # y se suma con el resultado de aplicar dias_reservados a la cola (tail).
  #
  # Ejemplo:
  # reservas = [%{dias: 3}, %{dias: 1}, %{dias: 4}]
  # dias_reservados(reservas)
  # = 3 + dias_reservados([%{dias: 1}, %{dias: 4}])
  # = 3 + (1 + dias_reservados([%{dias: 4}]))
  # = 3 + (1 + (4 + dias_reservados([])))
  # = 3 + 1 + 4 + 0 = 8
  def dias_reservados([head | tail]) do
    head[:dias] + dias_reservados(tail)
  end

  # Función principal:
  # Define una lista de reservas con cliente y días,
  # calcula el total de días reservados usando recursividad
  # e imprime el resultado final.
  def main() do
    reservas = [
      %{cliente: "juan", dias: 3},
      %{cliente: "jose", dias: 1},
      %{cliente: "maria", dias: 4},
      %{cliente: "luisa", dias: 6}
    ]

    total = dias_reservados(reservas)

    IO.puts("El total de dias reservados es #{total}")
  end
end

# Llamada principal al programa
Reservas.main()
