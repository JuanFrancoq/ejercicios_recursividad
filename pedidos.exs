defmodule Pedidos do
  # Módulo para calcular la cantidad total de productos pedidos usando recursividad.
  #
  # Tipo de recursividad implementada:
  # - Directa: la función `total_cantidad/1` se llama a sí misma directamente.
  # - Lineal: en cada llamada solo se hace una nueva llamada recursiva.
  # - No de Cola: la llamada recursiva no es la última operación,
  #   ya que primero se suma `head[:cantidad] + total_cantidad(tail)`.

  # Caso base:
  # Cuando la lista está vacía ([]), la cantidad total es 0.
  def total_cantidad([]), do: 0

  # Caso recursivo:
  # Se toma el valor de la clave :cantidad de la cabeza de la lista (head)
  # y se suma con el resultado de aplicar total_cantidad a la cola (tail).
  #
  # Ejemplo:
  # pedidos = [%{cantidad: 3}, %{cantidad: 5}, %{cantidad: 2}]
  # total_cantidad(pedidos)
  # = 3 + total_cantidad([%{cantidad: 5}, %{cantidad: 2}])
  # = 3 + (5 + total_cantidad([%{cantidad: 2}]))
  # = 3 + (5 + (2 + total_cantidad([])))
  # = 3 + 5 + 2 + 0 = 10
  def total_cantidad([head | tail]) do
    head[:cantidad] + total_cantidad(tail)
  end

  # Función principal:
  # Define una lista de pedidos con producto y cantidad,
  # calcula la suma total de las cantidades usando recursividad
  # e imprime el resultado final.
  def main() do
    pedidos = [
      %{producto: "Manzana", cantidad: 3},
      %{producto: "Banana", cantidad: 5},
      %{producto: "Pera", cantidad: 2}
    ]

    total = total_cantidad(pedidos)
    IO.puts("La cantidad total de productos pedidos es #{total}")
  end
end

# Llamada principal al programa
Pedidos.main()
