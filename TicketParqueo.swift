// ALUMNO: TOMY JOSE MONTUFAR ZUNIGA (202310050054)

import Foundation

class TicketParqueo {
    var numeroTicket: Int
    var vehiculo: Vehiculo
    var espacio: Espacio
    var horaEntrada: Int
    var horaSalida: Int?
    var totalPagar: Double
    var activo: Bool
    
    init(numeroTicket: Int, vehiculo: Vehiculo, espacio: Espacio, horaEntrada: Int) {
        self.numeroTicket = numeroTicket
        self.vehiculo = vehiculo
        self.espacio = espacio
        self.horaEntrada = horaEntrada
        self.horaSalida = nil
        self.totalPagar = 0.0
        self.activo = true
    }
    
    func registrarSalida(horaSalida: Int, tarifaHora: Double) {

        if horaSalida < horaEntrada {
            print("ERROR: La hora de salida no puede ser menor que la de entrada.")
            return
        }
        
        self.horaSalida = horaSalida
        self.activo = false
        self.totalPagar = calcularPago(tarifaHora: tarifaHora)
    }
    
    func calcularPago(tarifaHora: Double) -> Double {
        guard let salida = horaSalida else { return 0.0 }
        var horasEstacionado = salida - horaEntrada

        if horasEstacionado == 0 {
            horasEstacionado = 1
        }
        
        return Double(horasEstacionado) * tarifaHora
    }
    
    func mostrarTicket() {
        print("--- TICKET #\(numeroTicket) ---")
        print("Placa: \(vehiculo.placa)")
        print("Espacio: \(espacio.numero)")
        print("Hora Entrada: \(horaEntrada):00")
        if let salida = horaSalida {
            let horas = (salida - horaEntrada) == 0 ? 1 : (salida - horaEntrada)
            print("Hora Salida: \(salida):00")
            print("Horas Transcurridas: \(horas)")
            print("Total a Pagar: L \(String(format: "%.2f", totalPagar))")
        } else {
            print("Estado: Activo dentro del parqueo")
        }
    }
}