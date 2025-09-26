defmodule Balance do
  # Módulo para calcular el balance de una lista de números usando recursividad.
  #
  # Tipo de recursividad implementada:
  # - Directa: la función `balance/1` se llama a sí misma directamente.
  # - Lineal: en cada llamada solo se hace una nueva llamada recursiva.
  # - No de Cola: la llamada recursiva no es la última operación,
  #   ya que antes se suma `head + balance(tail)`.

  # Caso base:
  # Cuando la lista está vacía ([]), el balance es 0.
  def balance([]) do
    0
  end

  # Caso recursivo:
  # Se toma la cabeza de la lista (head) y se suma al resultado
  # de aplicar balance a la cola (tail).
  #
  # Ejemplo:
  # balance([100,200]) = 100 + balance([200])
  # balance([200])     = 200 + balance([])
  # balance([])        = 0
  # Resultado final: 300
  def balance([head | tail]) do
    head + balance(tail)
  end

  # Función principal:
  # Define una lista de valores, calcula su balance usando recursividad
  # e imprime el resultado final.
  def main do
    lista = [100, 200, -300, 400, -50, -15, 40]
    resultado = balance(lista)
    IO.puts("Beatriz el balance final es de $#{resultado} millones de pesos!!!")
  end
end

# Llamada principal al programa
Balance.main()
