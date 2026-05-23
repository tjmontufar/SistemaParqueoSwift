// ALUMNO: TOMY JOSE MONTUFAR ZUNIGA (202310050054)

import Foundation

// CREAR EL PARQUEO
print("-----------------------------------")
print("PARQUEO: Parqueo Tienda Sullys")
print("-----------------------------------\n")
let miParqueo = Parqueo(nombre: "Parqueo Tienda Sullys", tarifaHora: 20.0)
let reportero = ReporteParqueo(parqueo: miParqueo)

// ASIGNAR ESPACIOS DE PARQUEO
for i in 1...10 { // 10 espacios totales
    let espacio = Espacio(numero: i)
    miParqueo.agregarEspacio(espacio: espacio)
}

// ASIGNAR VEHICULOS MANUALMENTE
let v1 = Vehiculo(placa: "HCV0575", marca: "Toyota", color: "Azul", tipo: "Pickup")
let v2 = Vehiculo(placa: "PAV1234", marca: "Nissan", color: "Negro", tipo: "Carro")
let v3 = Vehiculo(placa: "TUK9078", marca: "Ford", color: "Verde", tipo: "Pickup")
let v4 = Vehiculo(placa: "HTU8970", marca: "Toyota", color: "Azul", tipo: "Carro")
let v5 = Vehiculo(placa: "DFG3457", marca: "Nissan", color: "Blanco", tipo: "Pickup")

// INGRESO DE VEHICULOS
miParqueo.ingresarVehiculo(vehiculo: v1, horaEntrada: 6)
miParqueo.ingresarVehiculo(vehiculo: v2, horaEntrada: 7)
miParqueo.ingresarVehiculo(vehiculo: v3, horaEntrada: 8)
miParqueo.ingresarVehiculo(vehiculo: v4, horaEntrada: 9)
miParqueo.ingresarVehiculo(vehiculo: v5, horaEntrada: 10)

// INGRESAR UN VEHICULO REPETIDO
miParqueo.ingresarVehiculo(vehiculo: v1, horaEntrada: 11)

// RETIRAR VEHICULO
miParqueo.retirarVehiculo(placa: "HCV0575", horaSalida: 12)
miParqueo.retirarVehiculo(placa: "DFG3457", horaSalida: 13)

// MOSTRAR REPORTES EN CONSOLA
print("-----------------------------------")
print("RESUMEN DE ESTADO DE PARQUEO")
print("-----------------------------------\n")
reportero.mostrarEspaciosDisponibles()
miParqueo.mostrarVehiculosDentro()
reportero.mostrarResumenOcupacion()
reportero.mostrarTotalRecaudado()