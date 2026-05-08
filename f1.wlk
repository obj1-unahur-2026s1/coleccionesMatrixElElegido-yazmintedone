//pilotos

object verstappen {
  var puntos= 437
  method ganar(){
        puntos = puntos + 25
    }
  method vueltaRapida () {
    if (puntos > 200) 
        puntos = puntos + 1
  }

  method puntos () = puntos
  method escuderia () = redBullRacing
}

object ganarCarrera {
    method ganar(piloto){
        return piloto.ganar ()
    }
}

object norris {
  var puntos= 374
  method escuderia () = mcLaren
  method estilo () = consistente
}

object consistente {
    method estilo(piloto) {
      return piloto.estilo ()
    }
}

object agresivo {
    method estilo(piloto) {
      return piloto.estilo ()
    }
}


object sainz {
  var puntos = 241
  method estilo () = consistente
}

object leclerc {
  var puntos = 356
  method escuderia () = ferrari
}

object piastri {
  var puntos = 292
  method ganar () {
    puntos = puntos + 25
  }
  method escuderia () = mcLaren
}
// escuderias
object mcLaren {
    var presupuesto = 415
    method presupuesto () {
        return presupuesto
    }
}

object redBullRacing {
  
}

object ferrari {
  
}

//neumaticos
object blando {
  
}

object  medio{
  
}

object duro {
  
}
