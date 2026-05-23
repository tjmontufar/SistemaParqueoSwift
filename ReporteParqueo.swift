// ALUMNO: TOMY JOSE MONTUFAR ZUNIGA (202310050054)

import Foundation

class ReporteParqueo {
    var parqueo: Parqueo
    
    init(parqueo: Parqueo) {
        self.parqueo = parqueo
    }
    
    func mostrarEspaciosDisponibles() {
        print("ESPACIOS DISPONIBLES:")
        let disponibles = parqueo.espacios.filter { !$0.ocupado }
        for esp in disponibles {
            print("Espacio \(esp.numero) - Disponible")
        }
        print("")
    }
    
    func mostrarEspaciosOcupados() {
        print("ESPACIOS OCUPADOS:")
        let ocupados = parqueo.espacios.filter { $0.ocupado }
        if ocupados.isEmpty {
            print("Ninguno")
        } else {
            for esp in ocupados {
                print("Espacio \(esp.numero) - Ocupado")
            }
        }
        print("")
    }
    
    func mostrarResumenOcupacion() {
        let ocupados = parqueo.espacios.filter { $0.ocupado }.count
        let disponibles = parqueo.espacios.filter { !$0.ocupado }.count
        print("RESUMEN DE ESPACIOS: [Ocupados: \(ocupados) | Disponibles: \(disponibles)]\n")
    }
    
    func mostrarTotalRecaudado() {
        let total = parqueo.tickets.reduce(0.0) { $0 + $1.totalPagar }
        print("TOTAL RECAUDADO:")
        print("L \(String(format: "%.2f", total))\n")
    }
}