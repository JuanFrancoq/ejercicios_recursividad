defmodule Contar do
  # Módulo para contar la cantidad de elementos en una lista usando recursividad.
  #
  # Tipo de recursividad implementada:
  # - Directa: la función `contar/1` se llama a sí misma directamente.
  # - Lineal: en cada llamada solo se hace una nueva llamada recursiva.
  # - No de Cola: la llamada recursiva no es la última operación,
  #   ya que primero se suma `1 + contar(tail)`.

  # Caso base:
  # Si la lista está vacía ([]), el conteo es 0.
  def contar([]) do
    0
  end

  # Caso recursivo:
  # Se ignora la cabeza de la lista (con `_`) y se suma 1
  # por cada elemento, más el conteo de la cola (tail).
  #
  # Ejemplo:
  # contar(["a","b","c"]) = 1 + contar(["b","c"])
  # contar(["b","c"])     = 1 + contar(["c"])
  # contar(["c"])         = 1 + contar([])
  # contar([])            = 0
  # Resultado final: 3
  def contar([_ | tail]) do
    1 + contar(tail)
  end

  # Función principal:
  # Define una lista, calcula la cantidad de elementos
  # usando recursividad e imprime el resultado final.
  def main do
    lista = ["a", "e", "i", "o", "u"]
    resultado = contar(lista)
    IO.puts("La cantidad de elementos de la lista es de #{resultado}")
  end
end

# Llamada principal al programa
Contar.main()
