// ALUMNO: TOMY JOSE MONTUFAR ZUNIGA (202310050054)

import Foundation

class Parqueo {
    var nombre: String
    var espacios: [Espacio]
    var tickets: [TicketParqueo]
    var tarifaHora: Double
    
    init(nombre: String, tarifaHora: Double) {
        self.nombre = nombre
        self.tarifaHora = tarifaHora
        self.espacios = []
        self.tickets = []
    }
    
    func agregarEspacio(espacio: Espacio) {
        espacios.append(espacio)
    }
    
    func mostrarEspacios() {
        for espacio in espacios {
            espacio.mostrarEspacio()
        }
    }
    
    func buscarEspacioDisponible() -> Espacio? {
        return espacios.first(where: { !$0.ocupado })
    }
    
    func ingresarVehiculo(vehiculo: Vehiculo, horaEntrada: Int) {

        if vehiculo.placa.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            print("ERROR: La placa no puede estar vacía.")
            return
        }
        

        if tickets.contains(where: { $0.vehiculo.placa == vehiculo.placa && $0.activo }) {
            print("ERROR: El vehículo con placa \(vehiculo.placa) ya se encuentra dentro del parqueo.")
            return
        }
        

        guard let espacioLibre = buscarEspacioDisponible() else {
            print("ERROR: No hay espacios disponibles en este momento.")
            return
        }
        
        espacioLibre.ocupar(vehiculo: vehiculo)
        
        let nuevoTicket = TicketParqueo(
            numeroTicket: tickets.count + 1,
            vehiculo: vehiculo,
            espacio: espacioLibre,
            horaEntrada: horaEntrada
        )
        tickets.append(nuevoTicket)
        
        print("Vehículo ingresado correctamente.")
        vehiculo.mostrarVehiculo()
        print("Espacio asignado: \(espacioLibre.numero)")
        print("Hora de entrada: \(horaEntrada):00\n")
    }
    
    func retirarVehiculo(placa: String, horaSalida: Int) {

        guard let ticketActivo = tickets.first(where: { $0.vehiculo.placa == placa && $0.activo }) else {
            print("ERROR: El vehículo con placa \(placa) no está registrado dentro del parqueo.")
            return
        }
        
        ticketActivo.registrarSalida(horaSalida: horaSalida, tarifaHora: tarifaHora)
        
        if !ticketActivo.activo {
            ticketActivo.espacio.liberar()
            print("SALIDA REGISTRADA")
            ticketActivo.mostrarTicket()
            print("")
        }
    }
    
    func mostrarVehiculosDentro() {
        print("VEHICULOS DENTRO:")
        let activos = tickets.filter { $0.activo }
        if activos.isEmpty {
            print("No hay vehículos dentro.")
        } else {
            for ticket in activos {
                print("Placa: \(ticket.vehiculo.placa)")
                print("Marca: \(ticket.vehiculo.marca)")
                print("Espacio: \(ticket.espacio.numero)")
                print("---------------------")
            }
        }
        print("")
    }
    
    func mostrarHistorialTickets() {
        print("=== HISTORIAL GENERAL ===")
        for ticket in tickets {
            ticket.mostrarTicket()
        }
    }
}