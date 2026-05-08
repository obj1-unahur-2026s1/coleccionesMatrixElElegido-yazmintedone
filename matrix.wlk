
object salto {
    method saltar (pasajero) {
        self.saltar(pasajero)
    }
}

object energia {
  method energia (pasajero) {
    self.energia(pasajero)
  }
}

object vitalidad {
  
}

object neo {
  var energia = 100
  
  method esElElegido () = true
  
  method saltar () {
    energia = energia / 2
  }
  
  method vitalidad() = energia /10
}

object morfeo {
  var vitalidad = 8
  var estaCansado = false

  method esElElegido () = false
  
  method saltar () {
    estaCansado = not estaCansado
    vitalidad = vitalidad - 1
  }
  
  method vitalidad () = vitalidad

}

object trinity {
  method esElElegido()= false

  method vitalidad () = 0

  method saltar () {} 
}

object nave {
  const pasajeros=[trinity, neo, morfeo]
   
  method pasajeros () = pasajeros

  method agregarPasajero (pasajero) {
    pasajeros.add(pasajero)
  }

  method bajarPasajero (pasajero) {
    pasajeros.remove(pasajero)
  }

  method cantidadPasajeros () {
    return pasajeros.size()
  }

  method pasajeroMayorVitalidad () {
    return pasajeros.max({p => p.vitalidad()})
  }

  method estaElElegido() {
    return pasajeros.any({p => p.esElElegido()})
  }

  method chocar () {
    pasajeros.forEach ({unPasajero => self.saltarYBajarAlElegido(unPasajero)})
  }

  method saltarYBajarAlElegido (unPasajero) {
    unPasajero.saltar()
    self.bajarPasajero(unPasajero)
  }

  method acelerar () {
    self.pasajeroSinElegido().forEach({p => p.saltar()})
  }
  method pasajeroSinElegido() {
    return pasajeros.filter ({p => not p.esElElegido()})
  }

  method pasajerosValiosos(){
    return pasajeros.filter ({p => p.vitalidad () > 5})
  }
  method pasajeroAlHorno () {
    return pasajeros.any ({p => p.vitalidad() == 0})
  }
  method enfrentarAgente () {
    return pasajeros.all ({p => p.vitalidad () > 2})
  }
  method pasajerosConVitalidadPar () {
    return pasajeros.count ({p => p.vitalidad().even()})
  }
  method cantidadPasajerosPar () {
    return self.pasajerosConVitalidadPar().size()
  }
  method simulacroDeCombate () {
    return pasajeros.forEach ({p => p.saltar() 
                                    p.saltar()
                                    p.saltar()})
  }
  method promedioVitalidad() {
    return pasajeros.sum({p=>p.vitalidad()})/self.cantidadPasajeros()
  }
  method elegirLimpiaBaño () {
    return pasajeros.randomized().first()
  }
  method listaVitalidad(){
    pasajeros.map({p=>p.vitalidad()})
  }
  method pasajerosMenorAMayor(){
    pasajeros.sortBy({a,b => a.vitalidad() < b.vitalidad()})
  }
  method cantidadDeElegidos() {
    return pasajeros.count({p =>p.esElElegido()})
  }
  method potenciaVital() {
    var potencia=1
    pasajeros.forEach({p=>potencia*= p.vitalidad()})
    return potencia
  }
  method estaEquilibrada() {
    return self.pasajeroMayorVitalidad()*2 < self.menorVitalidad()
  }
}

