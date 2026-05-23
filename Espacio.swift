// ALUMNO: TOMY JOSE MONTUFAR ZUNIGA (202310050054)

import Foundation

class Espacio {
    var numero: Int
    var ocupado: Bool
    var vehiculo: Vehiculo? 
    
    init(numero: Int) {
        self.numero = numero
        self.ocupado = false
        self.vehiculo = nil
    }
    
    func ocupar(vehiculo: Vehiculo) { 
        self.ocupado = true
        self.vehiculo = vehiculo
    }
    
    func liberar() {
        self.ocupado = false
        self.vehiculo = nil
    }
    
   func mostrarEspacio() {
        let estado = ocupado ? "Ocupado por \(vehiculo?.placa ?? "")" : "Disponible"
        print("Espacio \(numero) - \(estado)")
    }
}