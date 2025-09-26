defmodule Buscar do
  # Módulo para buscar un elemento dentro de una lista usando recursividad.
  #
  # Tipo de recursividad implementada:
  # - Directa: la función `buscar/2` se llama a sí misma directamente.
  # - Lineal: en cada llamada solo se hace una nueva llamada recursiva.
  # - No de Cola: la llamada recursiva no es la última operación,
  #   porque antes de devolver el resultado hay una comparación de patrones.
  #
  # Nota: Aunque la recursión parece "cola" porque devuelve el valor directo
  # de la llamada, realmente no es optimizable a cola en Elixir
  # ya que intervienen verificaciones de patrón antes de la llamada.

  # Caso base 1:
  # Si el primer elemento de la lista (head) coincide con elem,
  # se retorna true inmediatamente.
  def buscar(elem, [elem | _tail]), do: true

  # Caso recursivo:
  # Si el primer elemento no coincide, se ignora el head
  # y se busca en la cola (tail).
  #
  # Ejemplo:
  # buscar("c", ["a", "b", "c"]) -> buscar("c", ["b", "c"])
  # buscar("c", ["b", "c"]) -> buscar("c", ["c"])
  # buscar("c", ["c"]) -> true
  def buscar(elem, [_head | tail]), do: buscar(elem, tail)

  # Caso base 2:
  # Si la lista está vacía y no se encontró el elemento,
  # se retorna false.
  def buscar(_elem, []), do: false

  # Función principal:
  # Muestra la lista al usuario, pide un elemento,
  # lo busca usando la función recursiva y muestra si existe o no.
  def main() do
    lista = ["a", "b", "c", "d", "e", "f"]

    IO.puts("Lista: #{Enum.join(lista, ", ")}")

    elem = IO.gets("Escriba un elemento de la lista antes mostrada: ")
           |> String.trim()

    resultado = buscar(elem, lista)

    IO.puts("¿El elemento está? #{resultado}")
  end
end

# Llamada principal al programa
Buscar.main()
