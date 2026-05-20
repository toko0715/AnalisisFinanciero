//
//  IndicadoresFinancieros.swift
//  AnalisisFinanciero
//
//  Created by Jheremy Delgado on 19/05/26.
//


import Foundation
 
struct IndicadoresFinancieros {
    // Inputs
    let activoCorriente: Double
    let pasivoCorriente: Double
    let activoTotal: Double
    let pasivoTotal: Double
    let ventasNetas: Double
    let utilidadNeta: Double
 
    // MARK: - Cálculos
 
    var liquidezCorriente: Double {
        activoCorriente / pasivoCorriente
    }
 
    var capitalDeTrabajo: Double {
        activoCorriente - pasivoCorriente
    }
 
    var nivelEndeudamiento: Double {
        (pasivoTotal / activoTotal) * 100
    }
 
    var margenUtilidadNeta: Double {
        (utilidadNeta / ventasNetas) * 100
    }
 
    var roa: Double {
        (utilidadNeta / activoTotal) * 100
    }
 
    // MARK: - Interpretaciones
 
    var interpretacionLiquidez: String {
        if liquidezCorriente > 1 {
            return "La empresa tiene capacidad para pagar sus obligaciones."
        } else if liquidezCorriente == 1 {
            return "La empresa cubre justo sus obligaciones a corto plazo."
        } else {
            return "La empresa NO tiene suficiente capacidad para pagar sus obligaciones a corto plazo."
        }
    }
 
    var interpretacionCapitalTrabajo: String {
        if capitalDeTrabajo > 0 {
            return "Existe capital de trabajo positivo para operar con holgura."
        } else if capitalDeTrabajo == 0 {
            return "El capital de trabajo es nulo. No hay margen operativo."
        } else {
            return "Capital de trabajo negativo. Riesgo operativo elevado."
        }
    }
 
    var interpretacionEndeudamiento: String {
        if nivelEndeudamiento > 70 {
            return "La empresa presenta un alto nivel de endeudamiento."
        } else if nivelEndeudamiento >= 50 {
            return "Nivel de endeudamiento moderado. Vigilar el crecimiento de deudas."
        } else {
            return "Nivel de endeudamiento saludable."
        }
    }
 
    var interpretacionMargenNeto: String {
        if margenUtilidadNeta >= 15 {
            return "Buen margen de rentabilidad sobre las ventas."
        } else if margenUtilidadNeta >= 5 {
            return "Margen neto aceptable pero con espacio de mejora."
        } else {
            return "La rentabilidad de la empresa es reducida."
        }
    }
 
    var interpretacionROA: String {
        if roa >= 10 {
            return "Los activos generan buenas ganancias para la empresa."
        } else if roa >= 5 {
            return "ROA moderado. Los activos tienen rendimiento mejorable."
        } else {
            return "Baja capacidad de los activos para generar ganancias."
        }
    }
}
