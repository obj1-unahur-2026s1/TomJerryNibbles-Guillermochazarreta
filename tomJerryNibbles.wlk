object tom {
    var ultimoRatonAtrapado = jerry
    var energia = 50
    var distanciaRecorrida = 0
    method recorrerDistancia(unaDistancia){
        energia = energia - unaDistancia / 2
        distanciaRecorrida = distanciaRecorrida + unaDistancia
    }
    method velocidadMaxima(){
        return 5 + energia/10
    }
    method comerRaton(unRaton, unaDistancia){
        if (self.puedeCazarAUnRatonQueEstaA(unaDistancia)){
            self.comer(unRaton)
            self.recorrerDistancia(unaDistancia)
        }
    }
    method comer(unRaton){
        energia = energia + 12 + unRaton.peso()
        ultimoRatonAtrapado = unRaton
    }
    method cambiarEnergia(unNumero){
        energia = unNumero 
    }
    method puedeCazarAUnRatonQueEstaA(unaDistancia){
        return energia >= unaDistancia/2
    }
}
object jerry{
  var edad = 2
  method peso(){
    return edad * 20
  }
  method cumplirAños(){
    edad = edad + 1
  }
}

object nibbles {
  method peso(){
    return 35
  }
}