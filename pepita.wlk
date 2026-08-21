object pepita {
  var energia = 100
  var entrenador = rebeca

  method volar(distancia) {
    energia = energia - 10 - distancia/10
  }

  method descansar() {
    energia = energia + 10
  }

  method cansada() {
    return energia < 30
  }

  method comer(comida) {
    energia = energia + comida.energiaQueAporta()
  }

   method entrenador(_entrenador) {
   entrenador = _entrenador
  }

}

object alpiste {
  method energiaQueAporta() {
    return 25
  }
}

object manzana {
  var madurez = 1
  const aporteCalorico = 20

  method madurar() {
    madurez = madurez + 1
  }

  method energiaQueAporta() {
    return aporteCalorico * self._caloriasQueAporta()
  }

  method _caloriasQueAporta() { 
    return if (madurez >= 3) 0 else madurez
  }
}

object pepón {
  var energia = 30
  var entrenador = rebeca

  method comer(comida) {
    energia = (energia + comida.energiaQueAporta())/2
  }

  method volar(distancia) {
    energia = energia - 20 - (distancia*(0.002))
  }

  method cansado() {
    return energia < 34
  }

  method entrenador(_entrenador) {
   entrenador = _entrenador
  }
}

object rebeca {
  var ave = pepita
  var alimento = alpiste
  var cenas = 0

  method entrenar(nuevaAve) {
        ave = nuevaAve
        cenas = 0
  }

  method alimentar() {
     ave.comer(alimento)
     cenas = cenas + 1
  }

  method cenas() {
        return cenas
  }

  method ave(_ave) {
   ave = _ave
   _ave.entrenador(self)
  }

  method alimento(_alimento) {
    alimento = _alimento
  }

}

